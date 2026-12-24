#if Identity
    import Byte
    import GitHub_API
    import GitHub_API_Identity
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Testing

    @Suite struct `GitHub.API.Workflow.Identity.Request Tests` {
        @Test func `a job asks for a token of one audience with the bearer GitHub gave it`() async throws {
            let request = GitHub.API.Workflow.Identity.Request(address: "https://example.com/token?api-version=2.0", bearer: "invented")
            let client = HTTP.Client.answered { request in
                guard request.target.reference == "https://example.com/token?api-version=2.0&audience=https://example.org",
                    request.headers[.authorization].map(\.text) == ["Bearer invented"]
                else { return .init(status: .notFound, headers: [], content: []) }
                return .init(status: .ok, headers: [], content: [Byte](utf8: #"{"count":1,"value":"a.b.c"}"#))
            }
            #expect(try await request.token(for: "https://example.org", over: client) == "a.b.c")
            await #expect(throws: GitHub.API.Failure.refused(nil, .notFound)) { try await request.token(for: "other", over: client) }
        }

        @Test func `a client for an audience sends the token GitHub gave`() async throws {
            let request = GitHub.API.Workflow.Identity.Request(address: "https://example.com/token", bearer: "invented")
            let world = HTTP.Client.answered { request in
                let bearer = request.headers[.authorization].first?.text ?? ""
                return .init(status: .ok, headers: [], content: [Byte](utf8: bearer == "Bearer invented" ? #"{"value":"a.b.c"}"# : bearer))
            }
            let client = try await request.client(for: "https://example.org", over: world)
            let answer = try await client.send(.init(method: .get, target: .init(unchecked: "/"), headers: []))
            #expect(answer.content == [Byte](utf8: "Bearer a.b.c"))
        }

        @Test func `an answer without a token is unreadable`() async throws {
            let request = GitHub.API.Workflow.Identity.Request(address: "https://example.com/token", bearer: "invented")
            let client = HTTP.Client.answered { _ in .init(status: .ok, headers: [], content: [Byte](utf8: "{}")) }
            await #expect(throws: GitHub.API.Failure.unreadable) { try await request.token(for: "a", over: client) }
        }
    }
#endif
