import GitHub_API
import GitHub_API_Test_Support
import Operation_Walk
import Testing

@Suite
struct `GitHub.API.Page Tests` {
    static func pages() throws -> GitHub.Path {
        func list(_ names: [(Int, String)]) throws -> String {
            GitHub.Example.list("[" + names.map { #"{"id":\#($0.0),"name":"\#($0.1)"}"# }.joined(separator: ",") + "]", of: GitHub.MinimalRepository.self)
        }
        let first = try list([(1, "a"), (2, "b")])
        let second = try list([(2, "b"), (3, "c")])
        let next = #"<https://api.github.com/organizations/1/repos?per_page=2&page=2>; rel="next""#
        let last = #"<https://api.github.com/organizations/1/repos?per_page=2&page=2>; rel="last""#
        return GitHub.Path(
            GitHub.API(sending: { request in
                switch request.target.reference {
                case "/orgs/rule-codes/repos?per_page=2&page=1":
                    Wire.response(.ok, first, headers: [("Link", "\(next), \(last)")])

                case "/orgs/rule-codes/repos?per_page=2&page=2":
                    Wire.response(.ok, second, headers: [("Link", #"<https://api.github.com/organizations/1/repos?per_page=2&page=1>; rel="prev""#)])

                case "/orgs/circle/repos?per_page=2&page=1":
                    Wire.response(.ok, second, headers: [("Link", #"<https://api.github.com/organizations/2/repos?per_page=2&page=1>; rel="next""#)])

                default:
                    Wire.response(.notFound, #"{"message":"Not Found"}"#)
                }
            })
        )
    }

    static func read(_ github: GitHub.Path, _ owner: String, _ page: GitHub.API.Page) async throws(GitHub.Failure) -> GitHub.API.Page.Listed<GitHub.MinimalRepository> {
        let reply = try await github.orgs(owner).repos.listReply(perPage: page.size.count, page: page.number)
        return try .init(reply.body, link: reply.headers.link)
    }

    @Test
    func `the walk reads the next page from the generated Link header, and can keep the first of each`() async throws {
        let github = try Self.pages()
        let size = try #require(GitHub.API.Page.Size(rawValue: 2))
        let limit = try #require(Operation.Walk.Limit(pages: 10, items: 100))

        let every = try await GitHub.API.Page.walk(size: size, limit: limit) { page throws(GitHub.Failure) in try await Self.read(github, "rule-codes", page) }
        #expect(every.map(\.name) == ["a", "b", "b", "c"])

        let once = try await GitHub.API.Page.walk(size: size, limit: limit, unique: \.id) { page throws(GitHub.Failure) in
            try await Self.read(github, "rule-codes", page)
        }
        #expect(once.map(\.name) == ["a", "b", "c"])
    }

    @Test
    func `the walk stops at its bounds, at a page it read before and at a refusal`() async throws {
        let github = try Self.pages()
        let size = try #require(GitHub.API.Page.Size(rawValue: 2))
        func failure(of owner: String, pages: UInt, items: UInt) async throws -> Either<GitHub.Failure, Operation.Walk.Error>? {
            let limit = try #require(Operation.Walk.Limit(pages: pages, items: items))
            do throws(Either<GitHub.Failure, Operation.Walk.Error>) {
                _ = try await GitHub.API.Page.walk(size: size, limit: limit) { page throws(GitHub.Failure) in try await Self.read(github, owner, page) }
                return nil
            } catch {
                return error
            }
        }
        #expect(try await failure(of: "rule-codes", pages: 1, items: 100) == .right(.pages))
        #expect(try await failure(of: "rule-codes", pages: 10, items: 3) == .right(.items))
        #expect(try await failure(of: "circle", pages: 10, items: 100) == .right(.cycle))
        #expect(try await failure(of: "nobody", pages: 10, items: 100) == .left(.refused(.init(message: "Not Found"), .notFound)))
    }

    @Test
    func `a next page without a number is unreadable, and no header or no next is the end`() throws {
        #expect(try GitHub.API.Page.next(nil) == nil)
        #expect(try GitHub.API.Page.next(#"<https://api.github.com/x?page=1>; rel="prev""#) == nil)
        for link in [#"<https://api.github.com/x?after=c>; rel="next""#, #"<https://api.github.com/x?page=0>; rel="next""#] {
            #expect(throws: GitHub.Failure.unreadable) { try GitHub.API.Page.next(link) }
        }
    }

    @Test
    func `a page's size stays within what GitHub takes`() {
        #expect([0, 101].allSatisfy { GitHub.API.Page.Size(rawValue: $0) == nil })
        #expect(GitHub.API.Page.Size(rawValue: 100) == .maximum)
        #expect(GitHub.API.Page().number == 1)
    }
}
