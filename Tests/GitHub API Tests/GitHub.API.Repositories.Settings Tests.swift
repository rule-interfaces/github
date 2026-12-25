import Byte
import Git
import GitHub_API
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_3339
import IETF_RFC_9110
import Interface
import JSON
import Testing

extension GitHub.API.Test.Unit {
    @Test
    func `a commit, a branch's rules, the rulesets and vulnerability reporting are read under the repository`() throws {
        #expect(try printed(.repositories(.commit(Self.slug, reference: "abc123"))).target.reference == "/repos/rule-codes/github/commits/abc123")
        #expect(try printed(.repositories(.rules(Self.slug, branch: "main"))).target.reference == "/repos/rule-codes/github/rules/branches/main")
        #expect(
            try printed(.repositories(.rulesets(Self.slug, parents: true))).target.reference
                == "/repos/rule-codes/github/rulesets?includes_parents=true"
        )
        #expect(try printed(.repositories(.ruleset(Self.slug, id: 7))).target.reference == "/repos/rule-codes/github/rulesets/7")
        #expect(
            try printed(.repositories(.reporting(Self.slug))).target.reference
                == "/repos/rule-codes/github/private-vulnerability-reporting"
        )
    }
}

extension GitHub.API.Test.Unit {
    @Test
    func `a repository's ruleset, vulnerability reporting and secret scanning are written under the repository`() throws {
        let tags = GitHub.API.Ruleset.Draft(
            name: "Protected tags",
            target: "tag",
            refs: ["~ALL"],
            rules: ["creation", "update", "deletion"],
            bypass: [.init(actor: 5, type: "RepositoryRole")]
        )
        let protect = try printed(.repositories(.protect(Self.slug, tags)))
        #expect(protect.method == .post)
        #expect(protect.target.reference == "/repos/rule-codes/github/rulesets")
        #expect(
            text(protect.content)
                == #"{"name":"Protected tags","target":"tag","enforcement":"active","bypass_actors":[{"actor_id":5,"actor_type":"RepositoryRole","bypass_mode":"always"}],"conditions":{"ref_name":{"include":["~ALL"],"exclude":[]}},"rules":[{"type":"creation"},{"type":"update"},{"type":"deletion"}]}"#
        )
        let replace = try printed(.repositories(.replace(Self.slug, ruleset: 7, tags)))
        #expect(replace.method == .put)
        #expect(replace.target.reference == "/repos/rule-codes/github/rulesets/7")

        let report = try printed(.repositories(.report(Self.slug)))
        #expect(report.method == .put)
        #expect(report.target.reference == "/repos/rule-codes/github/private-vulnerability-reporting")

        let update = try printed(.repositories(.update(Self.slug, .init(security: .init(isScanning: true)))))
        #expect(update.method == .patch)
        #expect(update.target.reference == "/repos/rule-codes/github")
        #expect(text(update.content) == #"{"security_and_analysis":{"secret_scanning":{"status":"enabled"}}}"#)
    }

    @Test
    func `an organization's ruleset names the repositories it holds for`() throws {
        let main = GitHub.API.Ruleset.Draft(
            name: "Protected main",
            target: "branch",
            refs: ["refs/heads/main"],
            repositories: ["~ALL"],
            rules: ["deletion", "non_fast_forward"],
            bypass: [.init(actor: nil, type: "OrganizationAdmin")]
        )
        let protect = try printed(.organizations(.protect("rule-codes", main)))
        #expect(protect.method == .post)
        #expect(protect.target.reference == "/orgs/rule-codes/rulesets")
        #expect(
            text(protect.content)
                == #"{"name":"Protected main","target":"branch","enforcement":"active","bypass_actors":[{"actor_id":null,"actor_type":"OrganizationAdmin","bypass_mode":"always"}],"conditions":{"ref_name":{"include":["refs/heads/main"],"exclude":[]},"repository_name":{"include":["~ALL"],"exclude":[]}},"rules":[{"type":"deletion"},{"type":"non_fast_forward"}]}"#
        )
        #expect(try printed(.organizations(.replace("rule-codes", ruleset: 9, main))).target.reference == "/orgs/rule-codes/rulesets/9")
        #expect(try printed(.organizations(.rulesets("rule-codes"))).target.reference == "/orgs/rule-codes/rulesets")
    }
}

extension GitHub.API.Test.Integration {
    static let settings: @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response = { request in
        switch request.target.reference {
        case "/repos/rule-codes/github/commits/abc":
            response(
                .ok,
                #"{"sha":"abc0abc0abc0abc0abc0abc0abc0abc0abc0abc0","node_id":"C_abc","parents":[{"sha":"p1","url":"u"},{"sha":"p2"}],"commit":{"message":"Fix it","author":{"name":"Coen","date":"2026-12-01T10:00:00Z"},"committer":{"name":"Coen","date":"2026-12-01T10:20:30Z"}}}"#
            )

        case "/repos/rule-codes/github/rules/branches/main":
            response(.ok, #"[{"type":"deletion","ruleset_id":7},{"type":"non_fast_forward","ruleset_id":7,"parameters":{}}]"#)

        case "/repos/rule-codes/github/rulesets?includes_parents=true":
            response(.ok, #"[{"id":7,"name":"main","target":"branch","enforcement":"active"},{"id":8,"name":"tags","target":"tag","enforcement":"evaluate"}]"#)

        case "/repos/rule-codes/github/rulesets/8":
            response(
                .ok,
                #"{"id":8,"name":"tags","target":"tag","source_type":"Organization","enforcement":"active","conditions":{"ref_name":{"exclude":[],"include":["~ALL"]}},"rules":[{"type":"creation"},{"type":"update","parameters":{}}],"bypass_actors":[],"current_user_can_bypass":"never"}"#
            )

        case "/repos/rule-codes/github/rulesets/9":
            response(.ok, #"{"id":9,"name":"push","target":"push","enforcement":"disabled"}"#)

        case "/repos/rule-codes/github/private-vulnerability-reporting":
            response(.ok, #"{"enabled":true}"#)

        default:
            response(.notFound, #"{"message":"Not Found","documentation_url":"https://docs.github.com"}"#)
        }
    }

    @Test(.timeLimit(.minutes(1)))
    func `a commit names its parents and a branch's rules and the rulesets are read as lists`() async throws {
        let github = GitHub.API(sending: Self.settings)

        #expect(
            try await github.repositories.commit(Self.slug, reference: "abc")
                == GitHub.API.Commit(
                    sha: try Git.Object.ID("abc0abc0abc0abc0abc0abc0abc0abc0abc0abc0"),
                    node: "C_abc",
                    parents: ["p1", "p2"],
                    message: "Fix it",
                    author: "Coen",
                    committed: IETF.RFC.`3339`.DateTime("2026-12-01T10:20:30Z")
                )
        )
        #expect(try await github.repositories.rules(Self.slug, branch: "main").items.map(\.type) == ["deletion", "non_fast_forward"])
        #expect(
            try await github.repositories.rulesets(Self.slug, parents: true).items
                == [
                    GitHub.API.Ruleset(id: 7, name: "main", target: "branch", enforcement: "active"),
                    GitHub.API.Ruleset(id: 8, name: "tags", target: "tag", enforcement: "evaluate"),
                ]
        )
        #expect(
            try await github.repositories.ruleset(Self.slug, id: 8)
                == GitHub.API.Ruleset.Detail(
                    id: 8,
                    target: "tag",
                    enforcement: "active",
                    include: ["~ALL"],
                    rules: ["creation", "update"],
                    bypass: "never"
                )
        )
        #expect(
            try await github.repositories.ruleset(Self.slug, id: 9)
                == GitHub.API.Ruleset.Detail(id: 9, target: "push", enforcement: "disabled", include: [], rules: [], bypass: nil)
        )
        #expect(try await github.repositories.reporting(Self.slug) == GitHub.API.Repository.Reporting(isEnabled: true))
    }

    @Test
    func `a repository's secret scanning is read where GitHub shows it`() throws {
        let coder = GitHub.API.Repository.Security.coder

        #expect(try coder.parse(#"{"secret_scanning":{"status":"enabled"}}"#) == GitHub.API.Repository.Security(isScanning: true))
        var written: [UInt8] = []
        try coder.serialize(.init(isScanning: false), into: &written)
        #expect(String(decoding: written, as: UTF8.self) == #"{"secret_scanning":{"status":"disabled"}}"#)
        #expect(try coder.parse(String(decoding: written, as: UTF8.self)) == GitHub.API.Repository.Security(isScanning: false))
    }
}

extension GitHub.API.Test.Unit {
    @Test
    func `a repository is created under its organization, public or private as the draft says`() throws {
        let draft = GitHub.API.Repository.Draft(
            name: "geomview",
            description: "Geomview's file formats",
            homepage: "https://rule.codes",
            isPrivate: false,
            hasWiki: false,
            initialized: true
        )
        let create = try printed(.organizations(.create("rule-codes", draft)))
        #expect(create.method == .post)
        #expect(create.target.reference == "/orgs/rule-codes/repos")
        #expect(
            text(create.content)
                == #"{"name":"geomview","description":"Geomview's file formats","homepage":"https://rule.codes","private":false,"has_wiki":false,"auto_init":true}"#
        )
    }
}

extension GitHub.API.Test.Unit {
    @Test
    func `a fork is asked of its source, with the organization, the name and the branches it takes`() throws {
        let draft = GitHub.API.Repository.Fork(organization: "rule-forks", name: "groue-GRDB.swift", isDefaultBranchOnly: true)
        let fork = try printed(.repositories(.fork(.init(owner: "groue", name: "GRDB.swift"), draft)))
        #expect(fork.method == .post)
        #expect(fork.target.reference == "/repos/groue/GRDB.swift/forks")
        #expect(text(fork.content) == #"{"organization":"rule-forks","name":"groue-GRDB.swift","default_branch_only":true}"#)
        #expect(try GitHub.API.Repository.Fork.coder.parse(text(fork.content)) == draft)
    }
}
