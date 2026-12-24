#if HTTPClient
    import Byte
    import GitHub_API_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension GitHub.API {
        @Suite
        struct Client {}
    }

    extension GitHub.API.Client {
        static func field(_ name: Swift.String) -> IETF.RFC.`9110`.Field.Name { .init(unchecked: name) }

        @Test(.timeLimit(.minutes(1)))
        func `the API is asked with the token and version, and OAuth's pages without them`() async throws {
            let http = HTTP.Client.answered { request in
                let login = request.target.reference?.contains("/login/oauth/") == true
                #expect(request.target.reference?.hasPrefix(login ? "https://github.com/" : "https://api.github.com/") == true)
                #expect(request.headers[Self.field("User-Agent")].first?.text == "census")
                #expect(request.headers[Self.field("Authorization")].first?.text == (login ? nil : "Bearer t"))
                #expect(request.headers[Self.field("X-GitHub-Api-Version")].first?.text == (login ? nil : "2022-11-28"))
                return .init(status: .noContent, content: nil)
            }
            let client = try GitHub.client(token: "t", agent: "census", version: "2022-11-28", over: http)

            for path in ["/repos/o/r", "/login/oauth/access_token"] {
                #expect(try await client.send(.init(method: .get, target: .init(unchecked: path))).status == .noContent)
            }
        }
    }
#endif
