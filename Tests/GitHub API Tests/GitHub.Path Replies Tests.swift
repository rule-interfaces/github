import GitHub_API
import GitHub_API_Test_Support
import IETF_RFC_3339
import IETF_RFC_3986
import Testing

@Suite
struct `GitHub.Path Replies Tests` {
    static let repository = #"{"id":5,"name":"github","full_name":"rule-codes/github","private":true,"visibility":"private","pushed_at":null}"#

    @Test
    func `a refusal keeps GitHub's message and the status, and one without a readable body its status alone`() async {
        let said = Wire.path(.notFound, #"{"message":"Not Found","documentation_url":"https://docs.github.com/rest","status":"404"}"#)
        let expected = GitHub.BasicError(message: "Not Found", documentationUrl: "https://docs.github.com/rest", status: "404")
        await #expect(throws: GitHub.Failure.refused(expected, .notFound)) { try await said.repos("o", "r").get() }

        let page = Wire.path(.badGateway, "<html>")
        await #expect(throws: GitHub.Failure.refused(nil, .badGateway)) { try await page.repos("o", "r").get() }
    }

    @Test
    func `a call that was not sent is unreachable`() {
        struct Lost: Swift.Error {}
        #expect(GitHub.Failure.unreachable(Lost()) == .unreachable)
    }

    @Test
    func `a repository nobody pushed to, without a language, is read by its name and by its id`() async throws {
        let text = GitHub.Example.text(Self.repository, of: GitHub.FullRepository.self)
        #expect(!text.contains(#""language""#) && !text.contains(#""has_discussions""#))
        let github = Wire.path(.ok, text)

        let named = try await github.repos("rule-codes", "github").get()
        #expect(named.pushedAt == nil && named.language == nil && named.hasDiscussions == nil)
        #expect(named.private && named.visibility == "private")
        #expect(try await github.repository(5).get() == named)
    }

    @Test
    func `the fields GitHub shows only to some keep their absence`() async throws {
        let fork = #"{"id":5,"full_name":"rule-forks/x","parent":{"full_name":"groue/GRDB.swift"},"security_and_analysis":{"secret_scanning":{"status":"enabled"}}}"#
        let shown = try GitHub.Example.value(fork, of: GitHub.FullRepository.self)
        #expect(shown.parent?.fullName == "groue/GRDB.swift")
        #expect(shown.securityAndAnalysis?.secretScanning?.status == .enabled)

        let hidden = try GitHub.Example.value(Self.repository, of: GitHub.FullRepository.self)
        #expect(hidden.parent == nil && hidden.securityAndAnalysis == nil)
    }

    @Test
    func `a listed branch may leave out whether it is protected`() async throws {
        let sha = String(repeating: "a", count: 40)
        let github = Wire.path(.ok, #"[{"name":"main","commit":{"sha":"\#(sha)","url":"https://api.github.com/repos/o/r/commits/\#(sha)"}}]"#)
        let branches = try await github.repos("o", "r").branches.list()
        #expect(branches.map(\.commit.sha) == [sha])
        #expect(branches.first?.protected == nil)
    }

    @Test
    func `a comparison names the next page in its header, and a changed file may lack its blob`() async throws {
        let text = GitHub.Example.text(
            #"{"ahead_by":1,"behind_by":2,"files":[{"filename":"README.md"},{"filename":"README.txt","previous_filename":"Notes.txt"}]}"#,
            of: GitHub.CommitComparison.self
        )
        let github = Wire.path(.ok, text, headers: [("Link", #"<https://api.github.com/repositories/1/compare/a...b?per_page=2&page=2>; rel="next""#)])
        let reply = try await github.repos("o", "r").compare("a...b").getReply()
        #expect(try GitHub.API.Page.next(reply.headers.link) == 2)
        #expect(reply.body.behindBy == 2)
        #expect(reply.body.files?.map(\.previousFilename) == [nil, "Notes.txt"])
        #expect(reply.body.files?.allSatisfy { $0.sha == nil && $0.contentsUrl == nil } == true)
    }

    @Test
    func `a job that waits has no start, and one may lack the moment it was made`() async throws {
        let running = GitHub.Example.text(
            #"{"id":1,"name":"build","started_at":null,"completed_at":null,"conclusion":null}"#,
            of: GitHub.Job.self
        )
        let passed = GitHub.Example.text(#"{"id":2,"name":"test","conclusion":"success"}"#, of: GitHub.Job.self)
        let text = #"{"total_count":2,"jobs":[\#(running),\#(passed)]}"#
        let jobs = try await Wire.path(.ok, text).repos("o", "r").actions.run(9).jobs.list().jobs
        #expect(jobs.map(\.id) == [1, 2])
        #expect(jobs.allSatisfy { $0.startedAt == nil && $0.createdAt == nil })
        #expect(jobs.map(\.conclusion) == [nil, .success])
    }

    @Test
    func `a ruleset may say nothing of its bypass, or that there is none to tell`() async throws {
        for bypass in [#","current_user_can_bypass":null"#, ""] {
            let text = GitHub.Example.text(#"{"id":9,"name":"push","target":"push","enforcement":"disabled"\#(bypass)}"#, of: GitHub.RepositoryRuleset.self)
            let ruleset = try await Wire.path(.ok, text).repos("o", "r").ruleset(9).get()
            #expect(ruleset.id == 9 && ruleset.currentUserCanBypass == nil && ruleset.rules == nil)
        }
    }

    @Test
    func `an action that GitHub acknowledges without a body, or with an empty object, is done`() async throws {
        for (status, body) in [(HTTP.Status.created, ""), (.created, "{}"), (.created, "null")] {
            try await Wire.path(status, body).repos("o", "r").actions.run(42).rerunFailedJobs()
        }
        try await Wire.path(.accepted, "{}").repos("o", "r").actions.run(42).cancel()
        try await Wire.path(.noContent).repos("o", "r").collaborators("octocat").delete()
        #expect(try await Wire.path(.noContent).repos("o", "r").actions.workflow(.text("ci.yml")).dispatches(ref: "main") == nil)
    }

    @Test
    func `a fork that GitHub accepts with 202 is the repository it will be`() async throws {
        let text = GitHub.Example.text(Self.repository, of: GitHub.FullRepository.self)
        #expect(try await Wire.path(.accepted, text).repos("groue", "GRDB.swift").forks.create().id == 5)
    }

    @Test
    func `a collaborator check answers 204 yes and 404 no`() async throws {
        try await Wire.path(.noContent).repos("o", "r").collaborators("octocat").get()
        await #expect(throws: GitHub.Failure.refused(.init(message: "Not Found"), .notFound)) {
            try await Wire.path(.notFound, #"{"message":"Not Found"}"#).repos("o", "r").collaborators("octocat").get()
        }
    }

    @Test
    func `adding a collaborator answers 201 with an invitation and 204 for one there already`() async throws {
        let text = GitHub.Example.text(#"{"id":1,"permissions":"write"}"#, of: GitHub.RepositoryInvitation.self)
        #expect(try await Wire.path(.created, text).repos("o", "r").collaborators("octocat").replace(permission: "push")?.id == 1)
        #expect(try await Wire.path(.noContent).repos("o", "r").collaborators("octocat").replace(permission: "push") == nil)
    }

    @Test
    func `a repository without a security configuration answers 204, and a refusal is never none`() async throws {
        #expect(try await Wire.path(.noContent).repos("o", "r").codeSecurityConfiguration.get() == nil)

        let attached = #"{"status":"enforced","configuration":{"id":315875,"name":"rule","secret_scanning":"enabled"}}"#
        let shown = try await Wire.path(.ok, attached).repos("o", "r").codeSecurityConfiguration.get()
        #expect(shown?.status == .enforced && shown?.configuration?.id == 315875 && shown?.configuration?.secretScanning == .enabled)

        await #expect(throws: GitHub.Failure.refused(nil, .notFound)) { try await Wire.path(.notFound).repos("o", "r").codeSecurityConfiguration.get() }
    }

    @Test
    func `a zipball and a log are the address they moved to, or their bytes where the client followed it`() async throws {
        let moved = Wire.path(.found, headers: [("Location", "https://codeload.example/zip/main")])
        let there = GitHub.API.Download.moved(.init(unchecked: "https://codeload.example/zip/main"))
        let zipball = try await moved.repos("o", "r").zipball("main").getReply()
        #expect(try GitHub.API.Download(zipball.body, location: zipball.headers.location) == there)
        let log = try await moved.repos("o", "r").actions.job(9).logs.getReply()
        #expect(try GitHub.API.Download(log.body, location: log.headers.location) == there)

        #expect(try await Wire.path(.ok, "PK").repos("o", "r").zipball("main").get() == [Byte](utf8: "PK"))
        #expect(try await Wire.path(.ok, "line 1").repos("o", "r").actions.job(9).logs.get() == "line 1")
    }

    @Test
    func `a move without an address, or to one that is not https, is unreadable`() {
        for location in [nil, "http://logs.example/1", "logs"] {
            #expect(throws: GitHub.Failure.unreadable) { try GitHub.API.Download([Byte]?.none, location: location) }
        }
    }

    @Test
    func `a file gives its bytes, also over several lines, and one too large to be sent gives none`() async throws {
        let file = GitHub.Example.text(#"{"type":"file","encoding":"base64","content":"b246\nIHB1c2gK\n"}"#, of: GitHub.ContentFile.self)
        guard case .contentFile(let read) = try await Wire.path(.ok, file).repos("o", "r").contents("ci.yml").get() else {
            Issue.record("expected a file")
            return
        }
        #expect(read.bytes == [Byte](utf8: "on: push\n"))
        #expect(try GitHub.Example.value(#"{"type":"file","encoding":"none","content":""}"#, of: GitHub.ContentFile.self).bytes == nil)
        #expect(try GitHub.Example.value(#"{"type":"file","encoding":"base64","content":"b24*"}"#, of: GitHub.ContentFile.self).bytes == nil)
    }

    @Test
    func `a folder, a link and a submodule are told apart from a file`() async throws {
        let link = GitHub.Example.text(#"{"type":"symlink","target":"b"}"#, of: GitHub.ContentSymlink.self)
        guard case .list(let entries) = try await Wire.path(.ok, "[]").repos("o", "r").contents("Sources").get() else {
            Issue.record("expected a folder")
            return
        }
        #expect(entries.isEmpty)
        guard case .contentSymlink(let symlink) = try await Wire.path(.ok, link).repos("o", "r").contents("a").get() else {
            Issue.record("expected a link")
            return
        }
        #expect(symlink.target == "b")
    }

    @Test
    func `stars are read as accounts, and with their times where these were asked`() async throws {
        let user = GitHub.Example.text(#"{"login":"coenttb","id":1}"#, of: GitHub.SimpleUser.self)
        #expect(try await Wire.path(.ok, "[\(user)]").repos("o", "r").stargazers.list().map(\.login) == ["coenttb"])

        let timed = try await Wire.path(.ok, #"[{"starred_at":"2026-12-01T10:20:30Z","user":\#(user)}]"#).repos("o", "r").stargazers.timed()
        #expect(timed.first?.starredAt.value == (try IETF.RFC.`3339`.DateTime("2026-12-01T10:20:30Z")))
        #expect(timed.first?.user?.login == "coenttb")
    }

    @Test
    func `the signed-in user is a public or a private profile, as GitHub names its view`() async throws {
        let shown = GitHub.Example.text(#"{"login":"octocat","id":583231,"user_view_type":"public"}"#, of: GitHub.PublicUser.self)
        guard case .publicUser(let user) = try await Wire.path(.ok, shown).user.get() else {
            Issue.record("expected a public profile")
            return
        }
        #expect(user.login == "octocat" && user.id == 583231)

        let owner = GitHub.Example.text(#"{"login":"octocat","id":583231,"user_view_type":"private"}"#, of: GitHub.PrivateUser.self)
        guard case .privateUser(let own) = try await Wire.path(.ok, owner).user.get() else {
            Issue.record("expected a private profile")
            return
        }
        #expect(own.login == "octocat")
    }

    @Test
    func `an installation's token has its end as a time and shows in no text`() async throws {
        let github = Wire.path(.created, #"{"token":"ghs_secret","expires_at":"2026-12-22T20:00:00Z"}"#)
        let token = try await github.app.installation(7).accessTokens(.init(), .init())
        #expect(token.token == "ghs_secret")
        #expect(token.expiresAt.value == (try IETF.RFC.`3339`.DateTime("2026-12-22T20:00:00Z")))
        var shown = String(describing: token) + String(reflecting: token)
        dump(token, to: &shown)
        #expect(!shown.contains("ghs_secret"))
    }

    @Test
    func `an issue without a body or an author, and a pull request among the issues, are read`() async throws {
        let issue = GitHub.Example.text(#"{"number":3,"title":"t","body":null,"state":"open","user":null}"#, of: GitHub.Issue.self)
        let pull = GitHub.Example.text(
            #"{"number":4,"title":"p","state":"closed","pull_request":{"diff_url":null,"html_url":null,"patch_url":null,"url":null}}"#,
            of: GitHub.Issue.self
        )
        let issues = try await Wire.path(.ok, "[\(issue),\(pull)]").repos("o", "r").issues.list(state: .all)
        #expect(issues.map { $0.pullRequest == nil } == [true, false])
        #expect(issues.first?.body == nil && issues.first?.user == nil)
    }

    @Test
    func `a run without a name, a branch or an outcome is read, and a state GitHub adds is kept`() async throws {
        let text = GitHub.Example.text(#"{"id":9,"name":null,"head_branch":null,"status":"something_new","conclusion":null}"#, of: GitHub.WorkflowRun.self)
        let run = try await Wire.path(.ok, text).repos("o", "r").actions.run(9).get()
        #expect(run.name == nil && run.headBranch == nil && run.conclusion == nil)
        #expect(run.status == "something_new")
    }
}
