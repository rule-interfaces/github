import Byte
import Git
import GitHub_API
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Interface
import JSON
import Operation
import Operation_Walk
import Tagged
import Testing

extension GitHub.API.Test.Unit {
    @Test
    func `the commits after a commit are a page of a comparison, and the authors are asked by node id`() throws {
        let range = try printed(.repositories(.range(.init(repository: Self.slug, base: "a1", head: "main"))))
        let authors = try printed(.repositories(.authors(#require(.init(nodes: ["C_1", "C_2"])))))

        #expect(range.method == .get)
        #expect(range.target.reference == "/repos/rule-codes/github/compare/a1...main?per_page=100&page=1")
        #expect(authors.method == .post)
        #expect(authors.target.reference == "/graphql")
        #expect(text(authors.content).contains(#""variables":{"commits":["C_1","C_2"]}"#))
    }

    @Test
    func `the authors of no commit, or of more than 100, are not asked`() {
        #expect(GitHub.API.Commit.Authors(nodes: []) == nil)
        #expect(GitHub.API.Commit.Authors([]) == nil)
        #expect(GitHub.API.Commit.Authors(nodes: Array(repeating: "C_1", count: 100)) != nil)
        #expect(GitHub.API.Commit.Authors(nodes: Array(repeating: "C_1", count: 101)) == nil)
    }
}

extension GitHub.API.Test.Integration {
    static let linked = #"{"name":"Coen","email":"coen@example.com","user":{"__typename":"User","databaseId":1,"login":"coenttb"}}"#

    static let coauthor =
        #"{"name":"Octo","email":"583231+octocat@users.noreply.github.com","user":{"__typename":"User","databaseId":583231,"login":"octocat"}}"#

    static let bot =
        #"{"name":"dependabot[bot]","email":"49699333+dependabot[bot]@users.noreply.github.com","user":{"__typename":"User","databaseId":49699333,"login":"dependabot[bot]"}}"#

    static let unlinked = #"{"name":"Somebody","email":"somebody@example.com","user":null}"#

    static func authorship(_ sha: String, _ authors: [String], total: Int? = nil) -> String {
        #"{"oid":"\#(sha)","authors":{"totalCount":\#(total ?? authors.count),"nodes":[\#(authors.joined(separator: ","))]}}"#
    }

    static func answer(_ commits: String...) -> HTTP.Router.Response {
        response(.ok, #"{"data":{"nodes":[\#(commits.joined(separator: ","))]}}"#)
    }

    @Test(.timeLimit(.minutes(1)))
    func `the commits after a commit are walked and each names its author and co-authors as accounts`() async throws {
        let github = GitHub.API(sending: { request in
            switch request.target.reference {
            case "/repos/rule-codes/github/compare/a...main?per_page=2&page=1":
                Self.response(
                    .ok,
                    #"{"ahead_by":3,"behind_by":0,"commits":[\#(Self.commit("b")),\#(Self.commit("c"))]}"#,
                    headers: [("Link", #"<https://api.github.com/repos/rule-codes/github/compare/a...main?per_page=2&page=2>; rel="next""#)]
                )

            case "/repos/rule-codes/github/compare/a...main?per_page=2&page=2":
                Self.response(.ok, #"{"ahead_by":3,"behind_by":0,"commits":[\#(Self.commit("d"))]}"#)

            case "/graphql":
                Self.answer(
                    Self.authorship(Self.id("b"), [Self.linked, Self.coauthor]),
                    Self.authorship(Self.id("c"), [Self.bot]),
                    Self.authorship(Self.id("d"), [Self.unlinked])
                )

            default:
                Self.response(.notFound, #"{"message":"Not Found"}"#)
            }
        })
        let limit = try #require(Operation.Walk.Limit(pages: 10, items: 100))
        let first = GitHub.API.Commit.Range(repository: Self.slug, base: "a", head: "main", size: try #require(.init(rawValue: 2)))
        let commits = try await GitHub.API.Repositories.Range.walk(on: github.repositories, from: first, limit: limit)
        let request = try #require(GitHub.API.Commit.Authors(commits))
        let authorships = try await github.repositories.authors(request).commits

        #expect(commits.map(\.sha.rawValue) == ["b", "c", "d"].map { Self.id($0) })
        #expect(request.nodes == ["C_b", "C_c", "C_d"])
        #expect(
            authorships == [
                .init(
                    sha: try Git.Object.ID(Self.id("b")),
                    authors: [
                        .init(name: "Coen", email: "coen@example.com", account: .init(id: 1, login: "coenttb", kind: .user)),
                        .init(
                            name: "Octo",
                            email: "583231+octocat@users.noreply.github.com",
                            account: .init(id: 583231, login: "octocat", kind: .user)
                        ),
                    ]
                ),
                .init(
                    sha: try Git.Object.ID(Self.id("c")),
                    authors: [
                        .init(
                            name: "dependabot[bot]",
                            email: "49699333+dependabot[bot]@users.noreply.github.com",
                            account: .init(id: 49_699_333, login: "dependabot[bot]", kind: .bot)
                        )
                    ]
                ),
                .init(sha: try Git.Object.ID(Self.id("d")), authors: [.init(name: "Somebody", email: "somebody@example.com", account: nil)]),
            ]
        )
    }

    @Test
    func `an account keeps GitHub's type, and another type is not read`() throws {
        let coder = GitHub.API.User.Account.coder

        #expect(try coder.parse(#"{"__typename":"Organization","databaseId":2,"login":"rule-codes"}"#).kind == .organization)
        #expect(try coder.parse(#"{"__typename":"Bot","databaseId":3,"login":"dependabot"}"#).kind == .bot)
        #expect(throws: JSON.Error.self) { try coder.parse(#"{"__typename":"Mannequin","databaseId":4,"login":"m"}"#) }
    }

    @Test(.timeLimit(.minutes(1)))
    func `authors that GitHub left out, a missing commit and a query error are failures`() async throws {
        let short = GitHub.API(sending: { _ in Self.answer(Self.authorship(Self.id("b"), [Self.linked], total: 101)) })
        let missing = GitHub.API(sending: { _ in Self.answer("null") })
        let failing = GitHub.API(sending: { _ in
            Self.response(.ok, #"{"data":{"nodes":[null]},"errors":[{"type":"NOT_FOUND","message":"No node."}]}"#)
        })
        let request = try #require(GitHub.API.Commit.Authors(nodes: ["C_b"]))

        await #expect(throws: GitHub.API.Failure.unreadable) { try await short.repositories.authors(request) }
        await #expect(throws: GitHub.API.Failure.unreadable) { try await missing.repositories.authors(request) }
        await #expect(throws: GitHub.API.Failure.query([.init(message: "No node.", type: "NOT_FOUND")])) {
            try await failing.repositories.authors(request)
        }
    }
}
