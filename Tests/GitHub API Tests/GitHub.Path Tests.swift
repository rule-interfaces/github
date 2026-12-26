import GitHub_API
import GitHub_API_Test_Support
import IETF_RFC_3339
import Testing

@Suite
struct `GitHub.Path Tests` {
    static let slug = GitHub.API.Repository.Slug(owner: "rule-codes", name: "github")

    static func reads(_ reference: String, accept: String? = nil, _ call: (GitHub.Path.Repos.Item) async throws -> Void) async throws {
        let asked = try await Wire.asked { github in try await call(github.repos(slug)) }
        #expect(asked == .init(method: .get, reference: "/repos/rule-codes/github\(reference)", accept: accept))
    }

    static func sends(
        _ method: HTTP.Method,
        _ reference: String,
        _ body: String = "",
        _ call: (GitHub.Path.Repos.Item) async throws -> Void
    ) async throws {
        let asked = try await Wire.asked { github in try await call(github.repos(slug)) }
        #expect(asked == .init(method: method, reference: "/repos/rule-codes/github\(reference)", body: body))
    }

    @Test
    func `a repository is read by its name and by its id`() async throws {
        try await Self.reads("") { _ = try await $0.get() }
        #expect(try await Wire.asked { _ = try await $0.repository(42).get() } == .init(method: .get, reference: "/repositories/42"))
    }

    @Test
    func `a path, a branch, a ref and both ends of a comparison keep their slashes`() async throws {
        try await Self.reads("/contents/Sources/a%20b.swift") { _ = try await $0.contents("Sources/a b.swift").get() }
        try await Self.reads("/compare/main...claude/fix?per_page=1") { _ = try await $0.compare("main...claude/fix").get(perPage: 1) }
        try await Self.reads("/compare/a1...main?page=1&per_page=100") { _ = try await $0.compare("a1...main").get(page: 1, perPage: 100) }
        try await Self.reads("/branches/claude/fix") { _ = try await $0.branch("claude/fix").get() }
        try await Self.reads("/zipball/claude/fix", accept: "application/zip") { _ = try await $0.zipball("claude/fix").get() }
        try await Self.reads("/rules/branches/claude/fix") { _ = try await $0.rules.branch("claude/fix").list() }
        try await Self.reads("/commits/heads/main") { _ = try await $0.commits("heads/main").get() }
        try await Self.sends(.delete, "/git/refs/heads/claude/fix") { try await $0.git.refs("heads/claude/fix").delete() }
    }

    @Test
    func `what a repository holds is read under its owner and name`() async throws {
        try await Self.reads("/branches?per_page=100&page=1") { _ = try await $0.branches.list(perPage: 100, page: 1) }
        try await Self.reads("/traffic/views?per=day") { _ = try await $0.traffic.views.get(per: .day) }
        try await Self.reads("/traffic/clones") { _ = try await $0.traffic.clones.get() }
        try await Self.reads("/traffic/popular/paths") { _ = try await $0.traffic.popular.paths.list() }
        try await Self.reads("/traffic/popular/referrers") { _ = try await $0.traffic.popular.referrers.list() }
        try await Self.reads("/rulesets?includes_parents=true") { _ = try await $0.rulesets.list(includesParents: true) }
        try await Self.reads("/rulesets/7") { _ = try await $0.ruleset(7).get() }
        try await Self.reads("/private-vulnerability-reporting") { _ = try await $0.privateVulnerabilityReporting.get() }
        try await Self.reads("/code-security-configuration") { _ = try await $0.codeSecurityConfiguration.get() }
        try await Self.reads("/collaborators/octocat") { _ = try await $0.collaborators("octocat").get() }
        try await Self.reads("/actions/workflows?per_page=100&page=1") { _ = try await $0.actions.workflows.list(perPage: 100, page: 1) }
        try await Self.reads("/actions/workflows/census.yml/runs?per_page=20&page=1") {
            _ = try await $0.actions.workflow(.text("census.yml")).runs.list(perPage: 20, page: 1)
        }
        try await Self.reads("/actions/runs?branch=main&per_page=20") { _ = try await $0.actions.runs.list(branch: "main", perPage: 20) }
        try await Self.reads("/actions/runs/42") { _ = try await $0.actions.run(42).get() }
        try await Self.reads("/actions/runs/42/jobs?per_page=100&page=1") { _ = try await $0.actions.run(42).jobs.list(perPage: 100, page: 1) }
        try await Self.reads("/issues?state=open&per_page=100&page=1") { _ = try await $0.issues.list(state: .open, perPage: 100, page: 1) }
        try await Self.reads("/issues/7") { _ = try await $0.issue(7).get() }
        try await Self.reads("/issues/7/comments?per_page=100&page=1") { _ = try await $0.issue(7).comments.list(perPage: 100, page: 1) }
    }

    @Test
    func `the commits of a repository are listed from a time`() async throws {
        let since = try IETF.RFC.`3339`.DateTime("2026-12-15T10:00:00Z")
        try await Self.reads("/commits?since=2026-12-15T10:00:00Z&per_page=100&page=1") {
            _ = try await $0.commits.list(since: .init(since), perPage: 100, page: 1)
        }
    }

    @Test
    func `the stars are asked with their times under a media type of their own, and without them under none`() async throws {
        let plain = try await Wire.asked { _ = try await $0.repos(Self.slug).stargazers.list(page: 1) }
        let timed = try await Wire.asked { _ = try await $0.repos(Self.slug).stargazers.timed(page: 1) }
        #expect(plain == .init(method: .get, reference: "/repos/rule-codes/github/stargazers?page=1"))
        #expect(timed == .init(method: .get, reference: "/repos/rule-codes/github/stargazers?page=1", accept: "application/vnd.github.star+json"))
    }

    @Test
    func `an issue is opened, commented on and closed with a JSON body`() async throws {
        try await Self.sends(.post, "/issues", #"{"title":"Found","body":"Text","labels":["bug"]}"#) {
            _ = try await $0.issues.create(title: .text("Found"), body: "Text", labels: [.text("bug")])
        }
        try await Self.sends(.post, "/issues/7/comments", #"{"body":"Done"}"#) { _ = try await $0.issue(7).comments.create(body: "Done") }
        try await Self.sends(.patch, "/issues/7", #"{"state":"closed"}"#) { _ = try await $0.issue(7).update(state: .closed) }
    }

    @Test
    func `the log of a job is asked for without text/plain, which GitHub answers with 415`() async throws {
        try await Self.reads("/actions/jobs/9/logs", accept: nil) { _ = try await $0.actions.job(9).logs.get() }
    }

    @Test
    func `a workflow is dispatched by its file and the failed jobs of a run are started again`() async throws {
        try await Self.sends(.post, "/actions/workflows/ci.yml/dispatches", #"{"ref":"refs/heads/main","inputs":{"a":"1","b":"2"}}"#) {
            _ = try await $0.actions.workflow(.text("ci.yml")).dispatches(ref: "refs/heads/main", inputs: .object([("a", .string("1")), ("b", .string("2"))]))
        }
        let rerun = try await Wire.asked { try await $0.repos(Self.slug).actions.run(42).rerunFailedJobs() }
        #expect(rerun.method == .post)
        #expect(rerun.reference == "/repos/rule-codes/github/actions/runs/42/rerun-failed-jobs")
    }

    @Test
    func `a repository's settings are written under the repository`() async throws {
        try await Self.sends(.put, "/collaborators/octocat", #"{"permission":"pull"}"#) { _ = try await $0.collaborators("octocat").replace(permission: "pull") }
        try await Self.sends(.delete, "/collaborators/octocat") { try await $0.collaborators("octocat").delete() }
        try await Self.sends(.put, "/private-vulnerability-reporting") { try await $0.privateVulnerabilityReporting.replace() }
        try await Self.sends(.patch, "", #"{"security_and_analysis":{"secret_scanning":{"status":"enabled"}}}"#) {
            _ = try await $0.update(securityAndAnalysis: .init(secretScanning: .init(status: "enabled")))
        }
        try await Self.sends(.post, "/forks", #"{"organization":"rule-forks","name":"groue-GRDB.swift","default_branch_only":true}"#) {
            _ = try await $0.forks.create(organization: "rule-forks", name: "groue-GRDB.swift", defaultBranchOnly: true)
        }
    }

    @Test
    func `an organization's repositories are listed and made under the organization`() async throws {
        let list = try await Wire.asked { _ = try await $0.orgs("rule-codes").repos.list(type: .public, perPage: 100, page: 1) }
        #expect(list == .init(method: .get, reference: "/orgs/rule-codes/repos?type=public&per_page=100&page=1"))

        let made = try await Wire.asked {
            _ = try await $0.orgs("rule-codes").repos.create(name: "geomview", description: "Files", homepage: "https://rule.codes", private: false, hasWiki: false, autoInit: true)
        }
        #expect(made.method == .post)
        #expect(made.reference == "/orgs/rule-codes/repos")
        #expect(made.body == #"{"name":"geomview","description":"Files","homepage":"https://rule.codes","private":false,"has_wiki":false,"auto_init":true}"#)
    }

    @Test
    func `the signed-in user, an account by its id and an installation have their own paths`() async throws {
        #expect(try await Wire.asked { _ = try await $0.user.get() }.reference == "/user")
        #expect(try await Wire.asked { _ = try await $0.account(583231).get() }.reference == "/user/583231")
        #expect(try await Wire.asked { _ = try await $0.user.emails.list() }.reference == "/user/emails")
        #expect(try await Wire.asked { _ = try await $0.user.repos.list(type: .owner, page: 1) }.reference == "/user/repos?type=owner&page=1")
        #expect(try await Wire.asked { _ = try await $0.orgs("o").installation.get() }.reference == "/orgs/o/installation")
        #expect(try await Wire.asked { _ = try await $0.users("u").installation.get() }.reference == "/users/u/installation")
        #expect(try await Wire.asked { _ = try await $0.installation.repositories.list(perPage: 100, page: 1) }.reference == "/installation/repositories?per_page=100&page=1")

        let mint = try await Wire.asked { _ = try await $0.app.installation(7).accessTokens(.init(), .init(permissions: .init(contents: .read))) }
        #expect(mint == .init(method: .post, reference: "/app/installations/7/access_tokens", body: #"{"permissions":{"contents":"read"}}"#))
    }
}
