import Git
import IETF_RFC_3339
import JSON
import Tagged
import Testing

@testable import GitHub_API

enum `GitHub.Coder Tests` {}

extension `GitHub.Coder Tests` {
    @Suite("`GitHub.Coder Tests`.Unit")
    struct Unit {
        static func time(_ text: String = `GitHub JSON Tests`.time) throws -> IETF.RFC.`3339`.DateTime {
            try IETF.RFC.`3339`.DateTime(text)
        }

        static let account = GitHub.API.User.Account(id: .init(2), login: .init("rule-codes"), kind: .organization)

        static func author() throws -> GitHub.API.Commit.Author {
            GitHub.API.Commit.Author(name: "Coen", email: "coen@example.com", account: account)
        }

        static func authorship() throws -> GitHub.API.Commit.Authorship {
            GitHub.API.Commit.Authorship(sha: try Git.Object.ID("a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1"), authors: [try author()])
        }

        @Test
        func `the authors of commits are asked and answered in GitHub's text`() throws {
            try `GitHub JSON Tests`.trip(Self.account, GitHub.API.User.Account.coder)
            try `GitHub JSON Tests`.trip(try Self.author(), GitHub.API.Commit.Author.coder)
            try `GitHub JSON Tests`.trip(GitHub.API.Commit.Author(name: nil, email: nil, account: nil), GitHub.API.Commit.Author.coder)
            try `GitHub JSON Tests`.trip(try Self.authorship(), GitHub.API.Commit.Authorship.coder)
            try `GitHub JSON Tests`.trip(
                GitHub.API.Commit.Authors.Answer(commits: [try Self.authorship()]),
                GitHub.API.Commit.Authors.Answer.coder
            )
            try `GitHub JSON Tests`.trip(try #require(GitHub.API.Commit.Authors(nodes: ["C_a"])), GitHub.API.Commit.Authors.coder)
        }

        @Test
        func `an installation and its token keep their values through GitHub's text`() throws {
            try `GitHub JSON Tests`.trip(GitHub.API.Installation(id: .init(7)), GitHub.API.Installation.coder)
            try `GitHub JSON Tests`.trip(
                GitHub.API.Installation.Token(value: "ghs_1", expires: try Self.time()),
                GitHub.API.Installation.Token.coder
            )
        }

        @Test
        func `an owner's repositories are asked in GitHub's text, and other variables are not read`() throws {
            let request = GitHub.API.Owner.Repositories(owner: "rule-codes", public: false)
            try `GitHub JSON Tests`.trip(request, GitHub.API.Owner.Repositories.coder)
            var written: [UInt8] = []
            try GitHub.API.Owner.Repositories.coder.serialize(request, into: &written)
            let text = String(decoding: written, as: UTF8.self)

            func changed(_ part: String, to other: String) -> String {
                text.split(separator: part, omittingEmptySubsequences: false).joined(separator: other)
            }
            #expect(throws: JSON.Error.self) {
                try GitHub.API.Owner.Repositories.coder.parse(changed(#""privacy":null"#, to: #""privacy":"PRIVATE""#))
            }
            #expect(throws: JSON.Error.self) {
                try GitHub.API.Owner.Repositories.coder.parse(changed(#""first":100"#, to: #""first":0"#))
            }
        }

        @Test
        func `settings, grants and rulesets keep their values through GitHub's text`() throws {
            try `GitHub JSON Tests`.trip(
                GitHub.API.Repository.Change(security: .init(isScanning: true)),
                GitHub.API.Repository.Change.coder
            )
            try `GitHub JSON Tests`.trip(
                GitHub.API.Repository.Collaborator.Grant(permission: .maintain),
                GitHub.API.Repository.Collaborator.Grant.coder
            )
            let bypass = GitHub.API.Ruleset.Bypass(actor: 5, type: "Team")
            try `GitHub JSON Tests`.trip(bypass, GitHub.API.Ruleset.Bypass.coder)
            try `GitHub JSON Tests`.trip(GitHub.API.Ruleset.Bypass(actor: nil, type: "OrganizationAdmin"), GitHub.API.Ruleset.Bypass.coder)
            try `GitHub JSON Tests`.trip(
                GitHub.API.Ruleset.Draft(
                    name: "main",
                    target: "branch",
                    refs: ["~DEFAULT_BRANCH"],
                    repositories: ["github"],
                    rules: ["deletion"],
                    bypass: [bypass]
                ),
                GitHub.API.Ruleset.Draft.coder
            )
        }

        @Test
        func `a language, a listed issue and a comment keep their values through GitHub's text`() throws {
            try `GitHub JSON Tests`.trip(GitHub.API.Language(name: "Swift"), GitHub.API.Language.coder)
            try `GitHub JSON Tests`.trip(GitHub.API.Project.Addition(project: "P_1", content: "I_1"), GitHub.API.Project.Addition.coder)
            try `GitHub JSON Tests`.trip(
                GitHub.API.Workflow.Summary(id: 7, name: "CI", path: "ci.yml", state: "active"),
                GitHub.API.Workflow.Summary.coder
            )
            try `GitHub JSON Tests`.trip(
                GitHub.API.Issue.Listing.Entry(number: 3, title: "t", body: "b", state: .open, pull: true, labels: [], author: .init("coenttb")),
                GitHub.API.Issue.Listing.Entry.coder
            )
            try `GitHub JSON Tests`.trip(
                GitHub.API.Issue.Comments.Entry(
                    id: .init(1),
                    body: "b",
                    author: .init("coenttb"),
                    association: "OWNER",
                    app: "census",
                    created: try Self.time(),
                    address: "https://github.com/rule-codes/github/issues/1#issuecomment-1"
                ),
                GitHub.API.Issue.Comments.Entry.coder
            )
            let bare = try GitHub.API.Issue.Comments.Entry.coder.parse(
                #"{"id":1,"body":"b","user":{"login":"coenttb"},"created_at":"2026-12-01T10:20:30Z"}"#
            )
            #expect(bare.association.isEmpty && bare.address.isEmpty && bare.app == nil)
        }

        @Test
        func `every optional field of a profile, a job and a repository is written back`() throws {
            _ = try `GitHub JSON Tests`.fixture(
                #"{"login":"coenttb","id":1,"name":"Coen","email":"coen@example.com","avatar_url":"https://avatars.githubusercontent.com/u/1","#
                    + #""bio":"b","company":"c","blog":"d","location":"e","public_repos":1,"public_gists":0,"followers":2,"following":3,"#
                    + #""created_at":"2026-12-01T10:20:30Z","updated_at":"2026-12-01T10:20:30Z"}"#,
                GitHub.API.User.Profile.coder
            )
            _ = try `GitHub JSON Tests`.fixture(
                #"{"id":5,"name":"build","created_at":"2026-12-01T10:20:30Z","started_at":"2026-12-01T10:20:30Z","#
                    + #""completed_at":"2026-12-01T10:20:30Z","conclusion":"success","runner_name":"r"}"#,
                GitHub.API.Workflow.Run.Job.coder
            )
            _ = try `GitHub JSON Tests`.fixture(
                #"{"key":"apache-2.0","name":"Apache License 2.0","spdx_id":"Apache-2.0","url":"https://api.github.com/licenses/apache-2.0","node_id":"L_1"}"#,
                GitHub.API.Repository.License.coder
            )
            let pushed = try `GitHub JSON Tests`.fixture(
                #"{"id":5,"node_id":"R_5","name":"github","full_name":"rule-codes/github","owner":"#
                    + `GitHub JSON Tests`.account("Organization")
                    + #","html_url":"https://github.com/rule-codes/github","url":"https://api.github.com/repos/rule-codes/github","#
                    + #""homepage":null,"description":"d","private":false,"fork":false,"archived":false,"disabled":false,"#
                    + #""is_template":false,"has_issues":true,"has_projects":true,"has_downloads":true,"has_wiki":false,"has_pages":false,"#
                    + #""allow_forking":true,"language":null,"visibility":"public","default_branch":"main","topics":[],"#
                    + #""license":null,"stargazers_count":1,"forks_count":0,"open_issues_count":2,"watchers_count":1,"size":10,"#
                    + #""created_at":"2026-12-01T10:20:30Z","updated_at":"2026-12-01T10:20:30Z","pushed_at":"2026-12-01T10:20:30Z","#
                    + #""security_and_analysis":null}"#,
                GitHub.API.Repository.Metadata.coder
            )
            #expect(pushed.pushed != nil && pushed.homepage == nil)
            let unscoped = try GitHub.API.OAuth.Token.coder.parse(#"{"access_token":"gho_1","token_type":"bearer"}"#)
            #expect(unscoped.scope.isEmpty)
        }

        @Test
        func `a repository's secret scanning is read from any list of analyses`() throws {
            for (text, present) in [("null", false), ("[]", false), ("[1,2]", true), (#"{"a":1}"#, false)] {
                #expect(try GitHub.API.Reading.Present().parse(text) == present)
            }
            try `GitHub JSON Tests`.trip(true, GitHub.API.Reading.Present())
            try `GitHub JSON Tests`.trip(false, GitHub.API.Reading.Present())
            #expect(throws: JSON.Error.self) { try GitHub.API.Reading.Present().parse("[1 2]") }
        }
    }
}
