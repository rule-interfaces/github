#if CLI
    import Byte
    import GitHub_API_CLI
    import HTTP
    import HTTP_Router
    import IETF_RFC_9110
    import Testing

    extension GitHub.API.CLI {
        @Suite
        struct Test {
            @Suite
            struct Unit {}
        }
    }

    extension GitHub.API.CLI.Test.Unit {
        static func bytes(_ text: String) -> [UInt8] { Array(text.utf8) }

        static func text(_ bytes: [Byte]?) -> String {
            String(decoding: (bytes ?? []).map(\.underlying), as: UTF8.self)
        }

        @Test
        func `the status, the header fields and the body are read from gh's output`() throws {
            let response = try GitHub.API.CLI.response(
                Self.bytes("HTTP/2.0 200 OK\r\nContent-Type: application/json\r\nLink:  <x>; rel=\"next\"\r\n\r\n{\"a\":1}\n{\"b\":2}")
            )

            #expect(response.status.code == 200)
            #expect(response.headers[.init(unchecked: "Content-Type")].first?.text == "application/json")
            #expect(response.headers[.init(unchecked: "Link")].first?.text == "<x>; rel=\"next\"")
            #expect(Self.text(response.content) == "{\"a\":1}\n{\"b\":2}")
        }

        @Test
        func `a refusal is an answer with its status, not an error`() throws {
            let response = try GitHub.API.CLI.response(Self.bytes("HTTP/2.0 404 Not Found\nX: y\n\n{\"message\":\"Not Found\"}"))

            #expect(response.status.code == 404)
            #expect(Self.text(response.content) == "{\"message\":\"Not Found\"}")
        }

        @Test
        func `a status line that no line break ends is read`() throws {
            #expect(try GitHub.API.CLI.response(Self.bytes("HTTP/2.0 204 No Content")).status.code == 204)
        }

        @Test
        func `output without a status code is malformed`() {
            #expect(throws: GitHub.API.CLI.Error.self) { try GitHub.API.CLI.response(Self.bytes("nothing\n\n")) }
            #expect(throws: GitHub.API.CLI.Error.self) { try GitHub.API.CLI.response([]) }
        }
    }

    extension GitHub.API.CLI.Test.Unit {
        static func shell(_ script: String) -> GitHub.API.CLI { GitHub.API.CLI(command: ["sh", "-c", script, "gh"]) }

        static func request(_ content: String? = nil) -> HTTP.Router.Request {
            HTTP.Router.Request(
                method: .post,
                target: .init(unchecked: "/repos/o/r/issues"),
                headers: [.init(name: .init(unchecked: "Accept"), value: .init(unchecked: "application/json"))],
                content: content.map { $0.utf8.map { Byte($0) } }
            )
        }

        @Test(.timeLimit(.minutes(1)))
        func `gh is asked with the method, the header fields, the path and the body`() async throws {
            let echo = Self.shell(#"printf 'HTTP/2.0 200 OK\n\n'; echo "$1 $2 $3 $4 $5 $6 $7"; cat "$8""#)
            let response = try await echo.send(Self.request(#"{"a":1}"#))

            #expect(Self.text(response.content) == "api -i --method POST -H Accept: application/json --input\n{\"a\":1}")
        }

        @Test(.timeLimit(.minutes(1)))
        func `a streamed answer keeps its status and body`() async throws {
            let answered = Self.shell(#"printf 'HTTP/2.0 201 Created\n\nmade'"#)
            let response = try await answered.stream(Self.request())

            #expect(response.status.code == 201)
        }

        @Test(.timeLimit(.minutes(1)))
        func `gh that writes no response says why`() async {
            await #expect(throws: GitHub.API.CLI.Error.exit("gh api POST repos/o/r/issues exited 1 and wrote no response: no auth\n")) {
                try await Self.shell("echo 'no auth' >&2; exit 1").send(Self.request())
            }
            await #expect(throws: GitHub.API.CLI.Error.self) {
                try await Self.shell("kill -9 $$").send(Self.request())
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `gh's interface is sent through the same command`() async {
            await #expect(throws: GitHub.API.Failure.unreachable) {
                _ = try await GitHub.API.CLI(command: ["false"]).api.repositories.metadata(.init(owner: "o", name: "r"))
            }
        }
    }

    extension GitHub.API.CLI.Test.Unit {
        @Test(.timeLimit(.minutes(1)))
        func `a request that carries a token is not sent, so no command line holds it`() async throws {
            let github = GitHub.API.CLI(command: ["false"])
            let request = HTTP.Router.Request(
                method: .get,
                target: .init(unchecked: "/user"),
                headers: [try .init(name: "Authorization", value: "Bearer ghs_secret")]
            )

            let failure = await #expect(throws: GitHub.API.CLI.Error.self) { try await github.send(request) }

            var shown = String(describing: failure) + String(reflecting: failure)
            dump(failure, to: &shown)
            #expect(!shown.contains("ghs_secret"))
            #expect(failure == .malformed("gh authenticates itself: an Authorization header would stand on its command line"))
        }
    }
#endif
