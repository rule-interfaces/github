import Byte
import Git
import IETF_RFC_3339
import JSON
import Testing

@testable import GitHub_API

enum `GitHub JSON Tests` {
    static func fixture<Coder: JSON.Coding>(_ text: String, _ coder: Coder) throws(JSON.Error) -> Coder.Output {
        let value = try coder.parse(text)
        var written: [UInt8] = []
        try coder.serialize(value, into: &written)
        #expect(String(decoding: written, as: UTF8.self) == text)
        #expect(describes(coder.shape, try JSON.parse(text)), "the shape does not describe \(text)")
        return value
    }

    static func trip<Coder: JSON.Coding>(_ value: Coder.Output, _ coder: Coder) throws(JSON.Error) where Coder.Output: Equatable {
        var written: [UInt8] = []
        try coder.serialize(value, into: &written)
        let text = String(decoding: written, as: UTF8.self)
        #expect(try coder.parse(text) == value)
        #expect(describes(coder.shape, try JSON.parse(text)), "the shape does not describe \(text)")
    }

    static func describes(_ shape: JSON.Shape, _ value: JSON) -> Bool {
        switch shape {
        case .any: true
        case .string: value.isString
        case .boolean: value.isBool
        case .integer, .number: value.isNumber
        case .array(let element): value.array?.allSatisfy { describes(element, $0) } ?? false
        case .dictionary(let element): value.object?.allSatisfy { describes(element, $0.value) } ?? false

        case .object(let members):
            value.object.map { object in
                object.allSatisfy { entry in members.contains { $0.key == entry.key && describes($0.shape, entry.value) } }
                    && members.allSatisfy { member in !member.isRequired || object.contains { $0.key == member.key } }
            } ?? false

        case .optional(let wrapped): value.isNull || describes(wrapped, value)
        case .choice(let values): value.isString && values.contains(String(value))
        }
    }

    static let time = "2026-12-01T10:20:30Z"

    static func account(_ type: String) -> String {
        #"{"login":"coenttb","id":1,"node_id":"U_1","avatar_url":"https://avatars.githubusercontent.com/u/1","gravatar_id":"","#
            + #""url":"https://api.github.com/users/coenttb","html_url":"https://github.com/coenttb","type":""# + type
            + #"","site_admin":false}"#
    }

    static let user = account("User")

    static let sample = #"{"timestamp":"2026-12-01T10:20:30Z","count":3,"uniques":2}"#
}

extension `GitHub JSON Tests` {
    @Suite("`GitHub JSON Tests`.Unit")
    struct Unit {
        @Test
        func `a slug, an issue state and a visibility are coded as their text`() throws {
            let slug = try `GitHub JSON Tests`.fixture(#""rule-codes/json""#, GitHub.API.Repository.Slug.coder)
            #expect(slug.owner == .init("rule-codes"))
            #expect(throws: JSON.Error.self) { try GitHub.API.Repository.Slug.coder.parse(#""json""#) }
            #expect(try `GitHub JSON Tests`.fixture(#""closed""#, GitHub.API.Issue.State.coder) == .closed)
            #expect(try `GitHub JSON Tests`.fixture(#""private""#, GitHub.API.Repository.Visibility.coder) == .private)
        }

        @Test
        func `owners, users and their licenses keep GitHub's text`() throws {
            let user = try `GitHub JSON Tests`.fixture(`GitHub JSON Tests`.user, GitHub.API.User.Summary.coder)
            #expect(user.login == .init("coenttb"))
            #expect(user.id == .init(1))
            let owner = try `GitHub JSON Tests`.fixture(
                `GitHub JSON Tests`.account("Organization"),
                GitHub.API.Owner.Summary.coder
            )
            #expect(owner.type == "Organization")
            let license = try `GitHub JSON Tests`.fixture(
                #"{"key":"apache-2.0","name":"Apache License 2.0","spdx_id":"Apache-2.0","url":null,"node_id":"L_1"}"#,
                GitHub.API.Repository.License.coder
            )
            #expect(license.url == nil)
            let profile = try `GitHub JSON Tests`.fixture(
                #"{"login":"coenttb","id":1,"name":null,"email":null,"avatar_url":"https://avatars.githubusercontent.com/u/1","bio":null,"#
                    + #""company":null,"blog":"","location":null,"public_repos":1,"public_gists":0,"followers":2,"following":3,"#
                    + #""created_at":"2026-12-01T10:20:30Z","updated_at":"2026-12-01T10:20:30Z"}"#,
                GitHub.API.User.Profile.coder
            )
            #expect(profile.followers == 2)
            let email = try `GitHub JSON Tests`.fixture(
                #"{"email":"coen@example.com","primary":true,"verified":true,"visibility":null}"#,
                GitHub.API.User.Email.coder
            )
            #expect(email.primary)
            let stargazer = try `GitHub JSON Tests`.fixture(
                #"{"starred_at":"2026-12-01T10:20:30Z","user":"# + `GitHub JSON Tests`.user + "}",
                GitHub.API.Repository.Stargazer.coder
            )
            #expect(stargazer.user == user)
        }

        @Test
        func `a repository's metadata keeps GitHub's text`() throws {
            let text =
                #"{"id":5,"node_id":"R_5","name":"github","full_name":"rule-codes/github","owner":"#
                + `GitHub JSON Tests`.account("Organization")
                + #","html_url":"https://github.com/rule-codes/github","url":"https://api.github.com/repos/rule-codes/github","#
                + #""homepage":"https://rule.codes","description":null,"private":false,"fork":false,"archived":false,"disabled":false,"#
                + #""is_template":false,"has_issues":true,"has_projects":true,"has_downloads":true,"has_wiki":false,"has_pages":false,"#
                + #""allow_forking":true,"language":"Swift","visibility":"public","default_branch":"main","topics":["swift"],"#
                + #""license":{"key":"apache-2.0","name":"Apache License 2.0","spdx_id":"Apache-2.0","url":null,"node_id":"L_1"},"#
                + #""stargazers_count":1,"forks_count":0,"open_issues_count":2,"watchers_count":1,"size":10,"#
                + #""created_at":"2026-12-01T10:20:30Z","updated_at":"2026-12-01T10:20:30Z","pushed_at":null,"#
                + #""security_and_analysis":{"secret_scanning":{"status":"enabled"}}}"#
            let metadata = try `GitHub JSON Tests`.fixture(text, GitHub.API.Repository.Metadata.coder)
            #expect(metadata.slug.description == "rule-codes/github")
            #expect(metadata.security == GitHub.API.Repository.Security(isScanning: true))
            #expect(metadata.topics == ["swift"])
            #expect(metadata.language == GitHub.API.Language(name: "Swift"))

            let unscanned = String(text.dropLast(#"{"secret_scanning":{"status":"enabled"}}}"#.count)) + #"{"dependabot":{}}}"#
            #expect(try GitHub.API.Repository.Metadata.coder.parse(unscanned).security == nil)
            #expect(metadata.parent == nil)
            let forked = String(text.dropLast()) + #","parent":{"full_name":"groue/GRDB.swift"}}"#
            #expect(try `GitHub JSON Tests`.fixture(forked, GitHub.API.Repository.Metadata.coder).parent == GitHub.API.Repository.Slug("groue/GRDB.swift"))

            let summary = try `GitHub JSON Tests`.fixture(
                #"{"id":5,"name":"github","archived":false,"disabled":false,"fork":false,"visibility":"public"}"#,
                GitHub.API.Repository.Summary.coder
            )
            #expect(summary.visibility == .public)
        }

        @Test
        func `traffic keeps GitHub's text`() throws {
            let sample = try `GitHub JSON Tests`.fixture(`GitHub JSON Tests`.sample, GitHub.API.Traffic.Sample.coder)
            #expect(sample.count == 3)
            let views = try `GitHub JSON Tests`.fixture(
                #"{"count":3,"uniques":2,"views":["# + `GitHub JSON Tests`.sample + "]}",
                GitHub.API.Traffic.Views.coder
            )
            #expect(views.views == [sample])
            let clones = try `GitHub JSON Tests`.fixture(
                #"{"count":3,"uniques":2,"clones":["# + `GitHub JSON Tests`.sample + "]}",
                GitHub.API.Traffic.Clones.coder
            )
            #expect(clones.clones == [sample])
            let path = try `GitHub JSON Tests`.fixture(
                #"{"path":"/rule-codes/github","title":"github","count":3,"uniques":2}"#,
                GitHub.API.Traffic.Path.coder
            )
            #expect(path.title == "github")
            let referrer = try `GitHub JSON Tests`.fixture(
                #"{"referrer":"github.com","count":3,"uniques":2}"#,
                GitHub.API.Traffic.Referrer.coder
            )
            #expect(referrer.referrer == "github.com")
        }

        @Test
        func `branches, commits and contents keep GitHub's text`() throws {
            let head = try `GitHub JSON Tests`.fixture(
                #"{"name":"main","commit":{"sha":"a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1","commit":{"tree":{"sha":"t1"}}}}"#,
                GitHub.API.Branch.Head.coder
            )
            #expect(head.tree == "t1")
            let summary = try `GitHub JSON Tests`.fixture(
                #"{"name":"main","commit":{"sha":"a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1"},"protected":true}"#,
                GitHub.API.Branch.Summary.coder
            )
            #expect(summary.protected)
            #expect(try GitHub.API.Branch.Summary.coder.parse(#"{"name":"main","commit":{"sha":"a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1"}}"#).protected == false)
            let comparison = try `GitHub JSON Tests`.fixture(#"{"ahead_by":1,"behind_by":2}"#, GitHub.API.Branch.Comparison.coder)
            #expect(comparison.behind == 2)
            #expect(comparison.files == nil)
            let renamed = try `GitHub JSON Tests`.fixture(
                #"{"ahead_by":1,"behind_by":0,"files":[{"filename":"README.md"},{"filename":"README.txt","previous_filename":"Notes.txt"}]}"#,
                GitHub.API.Branch.Comparison.coder
            )
            #expect(renamed.files == [.init(name: "README.md", previous: nil), .init(name: "README.txt", previous: "Notes.txt")])
            let commit = try `GitHub JSON Tests`.fixture(
                #"{"sha":"a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1","node_id":"C_1","parents":[{"sha":"b1"}],"commit":{"message":"Fix it","author":{"name":"Coen"},"committer":{"date":"2026-12-01T10:20:30Z"}}}"#,
                GitHub.API.Commit.coder
            )
            #expect(commit.node == "C_1")
            #expect(commit.parents == ["b1"])
            #expect(commit.message == "Fix it")
            #expect(commit.author == "Coen")
            #expect(commit.committed == (try IETF.RFC.`3339`.DateTime("2026-12-01T10:20:30Z")))
            #expect(try `GitHub JSON Tests`.fixture("[]", GitHub.API.Repository.Entry.coder) == .directory)
            #expect(try `GitHub JSON Tests`.fixture(#"{"type":"symlink"}"#, GitHub.API.Repository.Entry.coder) == .symbolicLink)
            let reporting = try `GitHub JSON Tests`.fixture(#"{"enabled":true}"#, GitHub.API.Repository.Reporting.coder)
            #expect(reporting.isEnabled)
            let rulesets = try `GitHub JSON Tests`.fixture(
                #"[{"id":7,"name":"main","target":"branch","enforcement":"active"}]"#,
                GitHub.API.Items<GitHub.API.Ruleset>.coder
            )
            #expect(rulesets.items.map(\.id) == [7])
            let rule = try `GitHub JSON Tests`.fixture(#"{"type":"pull_request","ruleset_id":7}"#, GitHub.API.Ruleset.Rule.coder)
            #expect(rule.ruleset == 7)
        }

        @Test
        func `a file gives its bytes, and what is no file in base64 is refused`() throws {
            let file = try `GitHub JSON Tests`.fixture(#"{"type":"file","encoding":"base64","content":"b246IHB1c2gK"}"#, GitHub.API.Repository.File.coder)
            #expect(String(decoding: file.content.map(\.bitPattern), as: UTF8.self) == "on: push\n")
            let lines = #"{"type":"file","encoding":"base64","size":9,"name":"ci.yml","content":"b246\nIHB1c2gK\n"}"#
            #expect(try GitHub.API.Repository.File.coder.parse(lines) == file)
            for text in [
                #"{"type":"file","encoding":"none","content":""}"#, #"{"type":"symlink","encoding":"base64","content":"b246"}"#,
                #"{"type":"file","encoding":"base64","content":"b24*"}"#, "[]",
            ] {
                #expect(throws: JSON.Error.self) { try GitHub.API.Repository.File.coder.parse(text) }
            }
        }

        @Test
        func `issues and messages keep GitHub's text`() throws {
            #expect(try `GitHub JSON Tests`.fixture(#"{"state":"closed"}"#, GitHub.API.Issue.Change.coder).state == .closed)
            #expect(try `GitHub JSON Tests`.fixture(#"{"title":"t","body":"b"}"#, GitHub.API.Issue.Draft.coder).labels.isEmpty)
            #expect(try `GitHub JSON Tests`.fixture(#"{"title":"t","body":"b","labels":["x"]}"#, GitHub.API.Issue.Draft.coder).labels == ["x"])
            #expect(try `GitHub JSON Tests`.fixture(#"{"body":"b"}"#, GitHub.API.Issue.Note.coder).body == "b")
            let summary = try `GitHub JSON Tests`.fixture(
                #"{"number":1,"node_id":"I_1","title":"t","state":"open"}"#,
                GitHub.API.Issue.Summary.coder
            )
            #expect(summary.nodeID == "I_1")
            let entry = try `GitHub JSON Tests`.fixture(
                #"{"id":1,"body":"b","user":{"login":"coenttb"},"author_association":"OWNER","performed_via_github_app":null,"#
                    + #""created_at":"2026-12-01T10:20:30Z","html_url":"https://github.com/rule-codes/github/issues/1#issuecomment-1"}"#,
                GitHub.API.Issue.Comments.Entry.coder
            )
            #expect(entry.app == nil)
            #expect(entry.author == .init("coenttb"))
            let message = try `GitHub JSON Tests`.fixture(
                #"{"message":"Not Found","documentation_url":"https://docs.github.com/rest"}"#,
                GitHub.API.Message.coder
            )
            #expect(message.type == nil)
        }

        @Test
        func `a listed issue keeps its body and tells a pull request apart`() throws {
            let issue = try GitHub.API.Issue.Listing.Entry.coder.parse(#"{"number":3,"title":"t","body":null,"state":"open","user":null}"#)
            #expect(issue.body.isEmpty)
            #expect(!issue.pull)
            #expect(issue.labels.isEmpty)
            #expect(issue.author == nil)
            let labelled = try GitHub.API.Issue.Listing.Entry.coder.parse(
                #"{"number":5,"title":"l","body":"","state":"open","labels":[{"id":1,"name":"upstream-filed","color":"fff"}],"user":{"login":"github-actions[bot]","id":2}}"#
            )
            #expect(labelled.author?.underlying == "github-actions[bot]")
            #expect(labelled.labels == ["upstream-filed"])
            let pull = try GitHub.API.Issue.Listing.Entry.coder.parse(
                #"{"number":4,"title":"p","body":"b","state":"closed","pull_request":{"url":"https://api.github.com/repos/o/r/pulls/4"}}"#
            )
            #expect(pull.pull)
            #expect(pull.body == "b")
            #expect(pull.state == .closed)
        }

        @Test
        func `workflows keep GitHub's text`() throws {
            let job = try `GitHub JSON Tests`.fixture(
                #"{"id":5,"name":"build","created_at":"2026-12-01T10:20:30Z","started_at":null,"completed_at":null,"#
                    + #""conclusion":"success","runner_name":null}"#,
                GitHub.API.Workflow.Run.Job.coder
            )
            #expect(job.conclusion == .success)
            #expect(job.started == nil)
            let unknown = try GitHub.API.Workflow.Run.Job.coder.parse(#"{"name":"build","started_at":"","conclusion":"stale"}"#)
            #expect(unknown.conclusion == nil)
            #expect(unknown.started == nil)
            let run = try `GitHub JSON Tests`.fixture(
                #"{"id":9,"status":"in_progress","conclusion":null,"head_sha":"c0ffee1","workflow_id":7,"event":"push","name":null,"head_branch":null,"created_at":null,"html_url":null,"run_attempt":null}"#,
                GitHub.API.Workflow.Run.Summary.coder
            )
            #expect(run.status == .inProgress)
            let named = try `GitHub JSON Tests`.fixture(
                #"{"id":9,"status":"completed","conclusion":"success","head_sha":"c0ffee1","workflow_id":7,"event":"push","name":"CI","head_branch":"main","created_at":"2026-12-19T10:00:00Z","html_url":"https://github.com/o/r/actions/runs/9","run_attempt":2}"#,
                GitHub.API.Workflow.Run.Summary.coder
            )
            #expect(named.attempt == 2 && run.attempt == nil)
            #expect(named.name == "CI" && named.branch == "main" && named.created != nil && named.address == "https://github.com/o/r/actions/runs/9")
            #expect(try `GitHub JSON Tests`.fixture(#"{"ref":"refs/heads/main"}"#, GitHub.API.Workflow.Trigger.coder).inputs.isEmpty)
            let trigger = try `GitHub JSON Tests`.fixture(#"{"ref":"refs/heads/main","inputs":{"a":"1","b":"2"}}"#, GitHub.API.Workflow.Trigger.coder)
            #expect(trigger.inputs == ["a": "1", "b": "2"])
            #expect(throws: JSON.Error.self) { try GitHub.API.Workflow.Trigger.coder.parse(#"{"ref":""}"#) }
        }

        @Test
        func `the GraphQL calls and OAuth keep GitHub's text`() throws {
            let item = try `GitHub JSON Tests`.fixture(
                #"{"data":{"addProjectV2ItemById":{"item":{"id":"PVTI_1"}}}}"#,
                GitHub.API.Project.Item.coder
            )
            #expect(item.id == "PVTI_1")
            let add = GitHub.API.Project.Addition(project: "P_1", content: "I_1")
            var written: [UInt8] = []
            try GitHub.API.Project.Addition.coder.serialize(add, into: &written)
            #expect(try GitHub.API.Project.Addition.coder.parse(String(decoding: written, as: UTF8.self)) == add)

            let page = try `GitHub JSON Tests`.fixture(
                #"{"data":{"repositoryOwner":{"__typename":"Organization","repositories":{"totalCount":2,"#
                    + #""pageInfo":{"hasNextPage":true,"endCursor":"c1"},"nodes":[{"databaseId":7,"name":"github","visibility":"PUBLIC","#
                    + #""isArchived":false,"isEmpty":false,"description":null}]}}}}"#,
                GitHub.API.Owner.Repositories.Page.coder
            )
            #expect(page.kind == .organization)
            #expect(page.next == "c1")
            #expect(page.entries.map(\.visibility) == [.public])
            #expect(page.entries.map(\.id) == [7])
            let none = try `GitHub JSON Tests`.fixture(#"{"data":{"repositoryOwner":null}}"#, GitHub.API.Owner.Repositories.Page.coder)
            #expect(none.kind == nil)
            #expect(throws: JSON.Error.self) {
                try GitHub.API.Owner.Repositories.Page.coder.parse(#"{"data":null,"errors":[{"message":"no"}]}"#)
            }

            let repositories = GitHub.API.Owner.Repositories(owner: "rule-codes", public: true, after: "c1")
            var request: [UInt8] = []
            try GitHub.API.Owner.Repositories.coder.serialize(repositories, into: &request)
            #expect(try GitHub.API.Owner.Repositories.coder.parse(String(decoding: request, as: UTF8.self)) == repositories)

            let token = try `GitHub JSON Tests`.fixture(
                #"{"access_token":"gho_1","token_type":"bearer","scope":"repo"}"#,
                GitHub.API.OAuth.Token.coder
            )
            #expect(token.value == "gho_1")
            let exchange = try `GitHub JSON Tests`.fixture(
                #"{"client_id":"c","client_secret":"s","code":"x","redirect_uri":"https://rule.codes/callback"}"#,
                GitHub.API.OAuth.Exchange.coder
            )
            #expect(exchange.redirect != nil)
            #expect(try `GitHub JSON Tests`.fixture(#"{"client_id":"c","client_secret":"s","code":"x"}"#, GitHub.API.OAuth.Exchange.coder).redirect == nil)
        }
    }
}
