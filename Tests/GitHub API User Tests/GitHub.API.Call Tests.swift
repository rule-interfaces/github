import GitHub_API
import Testing

@Suite
struct `GitHub.API.Call Tests` {
    static let answer: @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response = { request in
        var response = HTTP.Router.Response(status: .ok)
        guard request.target.reference == "/repos/o/r/branches?protected=true&per_page=1" else {
            response.status = .notFound
            return response
        }
        response.headers.append(.init(name: .init(unchecked: "Link"), value: .init(unchecked: #"<https://api.github.com/repositories/1/branches?per_page=1&page=2>; rel="next""#)))
        response.content = [Byte](utf8: #"[{"name":"main","commit":{"sha":"a1","url":"https://api.github.com/repos/o/r/commits/a1"},"protected":true}]"#)
        return response
    }

    @Test
    func `a call is made, and its whole reply read, through the public module alone`() async throws {
        let github = GitHub.Path(GitHub.API(sending: Self.answer))

        let branches: [GitHub.ShortBranch] = try await github.repos("o", "r").branches.list(protected: true, perPage: 1)
        #expect(branches.map(\.name) == ["main"])

        let reply = try await github.repos("o", "r").branches.listReply(protected: true, perPage: 1)
        #expect(reply.status == .ok)
        #expect(try GitHub.API.Page.next(reply.headers.link) == 2)

        await #expect(throws: GitHub.Failure.refused(nil, .notFound)) { try await github.repos("o", "absent").get() }
    }

    @Test
    func `the type of a call can be named, kept in a set and turned into a request and back`() throws {
        let call = GitHub.API.Call.repos(.branches(.list(owner: "o", repo: "r", .init(perPage: 1))))
        let kept: Set<GitHub.API.Call> = [call, call]
        #expect(kept.count == 1)

        let request = try GitHub.API.router.request(for: call)
        #expect(request.target.reference == "/repos/o/r/branches?per_page=1")
        #expect(try GitHub.API.router.call(for: request) == call)
    }

    @Test
    func `the names of Swift's own collections still mean Swift's own`() {
        let grouped = Dictionary(grouping: [1, 2, 3]) { $0 % 2 }
        #expect(grouped == [0: [2], 1: [1, 3]])
        #expect(Set([1, 1]).count == 1)
        #expect(Array(repeating: 1, count: 2) == [1, 1])
    }
}
