import Coder
import Git
import GitHub_API
import JSON
import Tagged
import Testing

@Suite(.timeLimit(.minutes(1)))
struct `GitHub.GraphQL Tests` {
    static let a = String(repeating: "a", count: 40)

    static func answering(_ body: String, _ status: HTTP.Status = .ok) -> GitHub.GraphQL {
        GitHub.GraphQL(sending: { _ in Wire.response(status, body) })
    }

    static func printed(_ call: GitHub.GraphQL.Call) throws -> String {
        let request = try GitHub.GraphQL.router.request(for: call)
        #expect(request.method == .post && request.target.reference == "/graphql")
        #expect(try GitHub.GraphQL.router.call(for: request) == call)
        return String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    @Test
    func `each query is asked under one address and read back as itself`() throws {
        let all = try Self.printed(.repositories(.init(owner: "rule-codes")))
        let open = try Self.printed(.repositories(.init(owner: "coenttb", public: true, after: "Y3Vyc29y")))
        let authors = try Self.printed(.authors(#require(.init(nodes: ["C_1", "C_2"]))))
        let add = try Self.printed(.add(.init(project: "PVT_1", content: "I_1")))
        #expect(all.contains(#""variables":{"owner":"rule-codes","after":null,"first":100,"privacy":null}"#))
        #expect(open.contains(#""variables":{"owner":"coenttb","after":"Y3Vyc29y","first":100,"privacy":"PUBLIC"}"#))
        #expect(authors.contains(#""variables":{"commits":["C_1","C_2"]}"#))
        #expect(add.contains("addProjectV2ItemById") && add.contains(#""variables":{"projectId":"PVT_1","contentId":"I_1"}"#))
    }

    @Test
    func `other variables of an owner's repositories are not read`() throws {
        let text = try Self.printed(.repositories(.init(owner: "rule-codes")))
        func changed(_ part: String, to other: String) -> String { text.split(separator: part, omittingEmptySubsequences: false).joined(separator: other) }
        #expect(throws: JSON.Error.self) { try GitHub.GraphQL.Owner.Repositories.coder.parse(changed(#""privacy":null"#, to: #""privacy":"PRIVATE""#)) }
        #expect(throws: JSON.Error.self) { try GitHub.GraphQL.Owner.Repositories.coder.parse(changed(#""first":100"#, to: #""first":0"#)) }
    }

    @Test
    func `an owner's page holds its kind, its count, its repositories and the next cursor`() async throws {
        let github = Self.answering(
            #"{"data":{"repositoryOwner":{"__typename":"Organization","repositories":{"totalCount":3,"pageInfo":{"hasNextPage":true,"endCursor":"c2"},"#
                + #""nodes":[{"databaseId":1,"name":"a","visibility":"PUBLIC","isArchived":false,"isEmpty":false,"description":"A"},"#
                + #"{"databaseId":2,"name":"b","visibility":"PRIVATE","isArchived":true,"isEmpty":true,"description":null}]}}}}"#
        )
        let request = GitHub.GraphQL.Owner.Repositories(owner: "rule-codes")
        let page = try await github.repositories(request)
        #expect(page.kind == .organization && page.total == 3)
        #expect(
            page.entries == [
                .init(id: 1, name: "a", visibility: .public, archived: false, description: "A"),
                .init(id: 2, name: "b", visibility: .private, archived: true, empty: true, description: nil),
            ]
        )
        #expect(request.next(after: page) == GitHub.GraphQL.Owner.Repositories(owner: "rule-codes", after: "c2"))

        var written: [UInt8] = []
        try GitHub.GraphQL.Owner.Repositories.Page.coder.serialize(page, into: &written)
        #expect(try GitHub.GraphQL.Owner.Repositories.Page.coder.parse(String(decoding: written, as: UTF8.self)) == page)
    }

    @Test
    func `an owner GitHub does not know is a page without a kind`() async throws {
        #expect(try await Self.answering(#"{"data":{"repositoryOwner":null}}"#).repositories(.init(owner: "nobody")).kind == nil)
    }

    @Test
    func `an error that GitHub answers with 200 is a refused query, and a refused request keeps its status`() async throws {
        let failing = Self.answering(#"{"data":null,"errors":[{"type":"FORBIDDEN","message":"no access"}]}"#)
        let refused = GitHub.Failure.query([.init(message: "no access", type: "FORBIDDEN")])
        await #expect(throws: refused) { try await failing.add(.init(project: "PVT_1", content: "I_1")) }
        await #expect(throws: refused) { try await failing.repositories(.init(owner: "nobody")) }

        let denied = Self.answering(#"{"message":"Bad credentials"}"#, .unauthorized)
        await #expect(throws: GitHub.Failure.refused(.init(message: "Bad credentials"), .unauthorized)) {
            try await denied.add(.init(project: "PVT_1", content: "I_1"))
        }
    }

    @Test
    func `an item added to a project is named by its id`() async throws {
        let added = Self.answering(#"{"data":{"addProjectV2ItemById":{"item":{"id":"PVTI_1"}}}}"#)
        #expect(try await added.add(.init(project: "P_1", content: "I_1")).id == "PVTI_1")
    }

    @Test
    func `the authors of no commit, or of more than 100, are not asked`() {
        #expect(GitHub.GraphQL.Commit.Authors(nodes: []) == nil)
        #expect(GitHub.GraphQL.Commit.Authors([]) == nil)
        #expect(GitHub.GraphQL.Commit.Authors(nodes: Array(repeating: "C_1", count: 100)) != nil)
        #expect(GitHub.GraphQL.Commit.Authors(nodes: Array(repeating: "C_1", count: 101)) == nil)
    }

    static func authorship(_ authors: String, total: Int) -> String {
        #"{"data":{"nodes":[{"oid":"\#(a)","authors":{"totalCount":\#(total),"nodes":[\#(authors)]}}]}}"#
    }

    static let linked = #"{"name":"Coen","email":"coen@example.com","user":{"__typename":"User","databaseId":1,"login":"coenttb"}}"#
    static let bot =
        #"{"name":"dependabot[bot]","email":"49699333+dependabot[bot]@users.noreply.github.com","user":{"__typename":"User","databaseId":49699333,"login":"dependabot[bot]"}}"#
    static let unlinked = #"{"name":"Somebody","email":"somebody@example.com","user":null}"#

    @Test
    func `a commit names its author and co-authors as accounts, a bot as a bot`() async throws {
        let github = Self.answering(Self.authorship([Self.linked, Self.bot, Self.unlinked].joined(separator: ","), total: 3))
        let commits = try await github.authors(#require(.init(nodes: ["C_a"]))).commits
        #expect(
            commits == [
                .init(
                    sha: try Git.Object.ID(Self.a),
                    authors: [
                        .init(name: "Coen", email: "coen@example.com", account: .init(id: 1, login: "coenttb", kind: .user)),
                        .init(
                            name: "dependabot[bot]",
                            email: "49699333+dependabot[bot]@users.noreply.github.com",
                            account: .init(id: 49_699_333, login: "dependabot[bot]", kind: .bot)
                        ),
                        .init(name: "Somebody", email: "somebody@example.com", account: nil),
                    ]
                )
            ]
        )
    }

    @Test
    func `an account keeps GitHub's type, and another type is not read`() throws {
        let coder = GitHub.GraphQL.Account.coder
        #expect(try coder.parse(#"{"__typename":"Organization","databaseId":2,"login":"rule-codes"}"#).kind == .organization)
        #expect(try coder.parse(#"{"__typename":"Bot","databaseId":3,"login":"dependabot"}"#).kind == .bot)
        #expect(throws: JSON.Error.self) { try coder.parse(#"{"__typename":"Mannequin","databaseId":4,"login":"m"}"#) }
    }

    @Test
    func `authors that GitHub left out, a missing commit and a query error are failures`() async throws {
        let request = try #require(GitHub.GraphQL.Commit.Authors(nodes: ["C_b"]))
        await #expect(throws: GitHub.Failure.unreadable) { try await Self.answering(Self.authorship(Self.linked, total: 101)).authors(request) }
        await #expect(throws: GitHub.Failure.unreadable) { try await Self.answering(#"{"data":{"nodes":[null]}}"#).authors(request) }
        await #expect(throws: GitHub.Failure.query([.init(message: "No node.", type: "NOT_FOUND")])) {
            try await Self.answering(#"{"data":{"nodes":[null]},"errors":[{"type":"NOT_FOUND","message":"No node."}]}"#).authors(request)
        }
    }
}
