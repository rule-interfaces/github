#if Git
    import Byte
    import Cardinal
    import Git
    import Git_Hosting
    import GitHub_API
    import GitHub_API_Git
    import GitHub_API_Test_Support
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import JSON
    import Testing
    import Time

    @Suite(.timeLimit(.minutes(1)))
    struct `Git.Hosting+GitHub.API Tests` {
        static let a = String(repeating: "a", count: 40)
        static let b = String(repeating: "b", count: 40)
        static let c = String(repeating: "c", count: 40)
        static let owner = Git.Hosting.Owner(name: "rule-codes")
        static let repository = Git.Repository(owner: owner, name: "git")

        static func response(_ status: IETF.RFC.`9110`.Status, _ body: String, headers: [(String, String)] = []) -> HTTP.Router.Response {
            var response = HTTP.Router.Response(status: status)
            for (name, value) in headers {
                response.headers.append(IETF.RFC.`9110`.Field(name: .init(unchecked: name), value: .init(unchecked: value)))
            }
            response.content = Array(body.utf8).map(Byte.init(bitPattern:))
            return response
        }

        static func filled<Value: JSON.Coded>(_ sparse: String, _ type: Value.Type) -> String {
            do throws(JSON.Error) {
                return try GitHub.Example.text(sparse, of: type)
            } catch {
                return "\(error)"
            }
        }

        static func summary(_ id: Int, _ name: String) -> String {
            filled(#"{"id":\#(id),"name":"\#(name)"}"#, GitHub.MinimalRepository.self)
        }

        static func commit(_ sha: String, _ time: String) -> String {
            filled(#"{"sha":"\#(sha)","commit":{"message":"m","author":{"name":"Coen","date":"\#(time)"},"committer":{"name":"Coen","date":"\#(time)"}}}"#, GitHub.Commit.self)
        }

        static let fake = GitHub.API(sending: { request in
            switch request.target.reference {
            case "/orgs/rule-codes/repos?type=all&per_page=100&page=1":
                response(
                    .ok,
                    "[\(summary(1, "a")),\(summary(2, "b"))]",
                    headers: [("Link", #"<https://api.github.com/organizations/1/repos?type=all&per_page=100&page=2>; rel="next""#)]
                )

            case "/orgs/rule-codes/repos?type=all&per_page=100&page=2":
                response(.ok, "[\(summary(3, "c"))]")

            case "/repos/rule-codes/git/commits?since=2026-12-01T10:00:00Z&per_page=100&page=1":
                response(
                    .ok,
                    "[\(commit(a, "2026-12-01T10:20:30Z")),\(commit(b, "2026-12-01T10:10:00Z"))]",
                    headers: [("Link", #"<https://api.github.com/repositories/1/commits?per_page=100&page=2>; rel="next""#)]
                )

            case "/repos/rule-codes/git/commits?since=2026-12-01T10:00:00Z&per_page=100&page=2":
                response(.ok, "[\(commit(c, "2026-12-01T10:00:00Z"))]")

            default:
                response(.notFound, #"{"message":"Not Found","documentation_url":"https://docs.github.com"}"#)
            }
        })

        @Test
        func `the repositories of an owner are walked over the organization's pages`() async throws {
            let hosting = Git.Hosting(Self.fake)

            #expect(
                try await hosting.repositories(of: Self.owner)
                    == ["a", "b", "c"].map { Git.Repository(owner: Self.owner, name: $0) }
            )
        }

        @Test
        func `the commits are newest first, from a moment on, and bounded by the limit`() async throws {
            let hosting = Git.Hosting(Self.fake)
            let since = Time.Instant(secondsSinceUnixEpoch: 1_796_119_200)

            let two = try await hosting.commits(in: Self.repository, since: since, limit: Cardinal(2))
            #expect(two.map(\.id.rawValue) == [Self.a, Self.b])
            #expect(two.first?.author == Git.Commit.Author(name: "Coen", address: ""))
            #expect(two.first?.time == Time.Instant(secondsSinceUnixEpoch: 1_796_119_200 + 1230))
            let all = try await hosting.commits(in: Self.repository, since: since, limit: Cardinal(10))
            #expect(all.map(\.id.rawValue) == [Self.a, Self.b, Self.c])
            #expect(try await hosting.commits(in: Self.repository, since: since, limit: .zero) == [])
        }

        @Test
        func `a moment outside the years 0 to 9999 is refused, not asked as another moment`() async throws {
            let hosting = Git.Hosting(Self.fake)
            let since = Time.Instant(secondsSinceUnixEpoch: 253_402_300_800)

            await #expect(throws: Git.Hosting.Failure.unknown) {
                try await hosting.commits(in: Self.repository, since: since, limit: Cardinal(2))
            }
        }

        @Test
        func `a GitHub failure is a hosting failure`() async throws {
            let hosting = Git.Hosting(Self.fake)
            let other = Git.Hosting.Owner(name: "nobody")

            await #expect(throws: Git.Hosting.Failure.unknown) {
                try await hosting.repositories(of: other)
            }
        }
    }
#endif
