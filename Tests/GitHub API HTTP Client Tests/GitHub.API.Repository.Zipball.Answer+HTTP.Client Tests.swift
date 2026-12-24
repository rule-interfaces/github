#if HTTPClient
    import Byte
    import GitHub_API_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension GitHub.API.Repository.Zipball.Answer {
        @Suite
        struct Following {}
    }

    extension GitHub.API.Repository.Zipball.Answer.Following {
        @Test(.timeLimit(.minutes(1)))
        func `a moved zipball is read at its location, and bytes are those bytes`() async throws {
            let http = HTTP.Client.answered { request in
                #expect(request.target.reference == "https://codeload.example/zip/main")
                return .init(status: .ok, content: [Byte](utf8: "PK"))
            }
            let moved = GitHub.API.Repository.Zipball.Answer.moved(.init(unchecked: "https://codeload.example/zip/main"))

            #expect(try await moved.bytes(over: http, agent: "census") == [Byte](utf8: "PK"))
            #expect(try await GitHub.API.Repository.Zipball.Answer.bytes([Byte](utf8: "held")).bytes(over: http, agent: "census") == [Byte](utf8: "held"))
        }

        @Test(.timeLimit(.minutes(1)))
        func `a refused location keeps its status`() async throws {
            let http = HTTP.Client.answered { _ in .init(status: .notFound, content: nil) }

            await #expect(throws: GitHub.API.Failure.refused(nil, .notFound)) {
                _ = try await GitHub.API.Repository.Zipball.Answer.moved(.init(unchecked: "https://codeload.example/gone")).bytes(over: http, agent: "census")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `a location that answers without a body is no bytes`() async throws {
            let http = HTTP.Client.answered { _ in .init(status: .noContent, content: nil) }
            let moved = GitHub.API.Repository.Zipball.Answer.moved(.init(unchecked: "https://codeload.example/empty"))

            #expect(try await moved.bytes(over: http, agent: "census") == [])
        }
    }
#endif
