#if HTTPClient
    import Byte
    import GitHub_API_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension GitHub.API.Workflow.Run.Job.Log.Answer {
        @Suite
        struct Following {}
    }

    extension GitHub.API.Workflow.Run.Job.Log.Answer.Following {
        @Test(.timeLimit(.minutes(1)))
        func `a moved log is read at its location over the plain client, with no token`() async throws {
            let authorization = IETF.RFC.`9110`.Field.Name(unchecked: "Authorization")
            let http = HTTP.Client.answered { request in
                #expect(request.target.reference == "https://logs.example/kept?sig=1")
                #expect(request.headers[authorization].isEmpty)
                #expect(request.headers[IETF.RFC.`9110`.Field.Name(unchecked: "User-Agent")].first?.text == "census")
                return .init(status: .ok, content: [Byte](utf8: "line 1\nline 2"))
            }
            let answer = GitHub.API.Workflow.Run.Job.Log.Answer.moved(.init(unchecked: "https://logs.example/kept?sig=1"))

            #expect(try await answer.text(over: http, agent: "census") == "line 1\nline 2")
        }

        @Test(.timeLimit(.minutes(1)))
        func `a log given as text is that text, and a refused location keeps its status`() async throws {
            let http = HTTP.Client.answered { _ in .init(status: .notFound, content: nil) }

            #expect(try await GitHub.API.Workflow.Run.Job.Log.Answer.text("held").text(over: http, agent: "census") == "held")
            await #expect(throws: GitHub.API.Failure.refused(nil, .notFound)) {
                _ = try await GitHub.API.Workflow.Run.Job.Log.Answer.moved(.init(unchecked: "https://logs.example/gone")).text(over: http, agent: "census")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `a location that answers without a body is an empty log`() async throws {
            let http = HTTP.Client.answered { _ in .init(status: .noContent, content: nil) }
            let moved = GitHub.API.Workflow.Run.Job.Log.Answer.moved(.init(unchecked: "https://logs.example/empty"))

            #expect(try await moved.text(over: http, agent: "census").isEmpty)
        }
    }
#endif
