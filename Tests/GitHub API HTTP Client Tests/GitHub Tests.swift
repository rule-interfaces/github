#if HTTPClient
    import Byte
    import GitHub_API_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Testing

    @Suite(.timeLimit(.minutes(1)))
    struct `GitHub Tests` {
        actor Asked {
            var targets: [Swift.String] = []
            func record(_ target: Swift.String) { targets.append(target) }
        }

        static func sent(to location: Swift.String, method: IETF.RFC.`9110`.Method = .get) async throws -> (asked: [Swift.String], status: IETF.RFC.`9110`.Status) {
            let asked = Asked()
            let http = HTTP.Client.answered { request in
                let target = request.target.reference ?? ""
                await asked.record(target)
                guard target.contains("/repos/") else { return .init(status: .ok, content: [Byte](utf8: "[1]")) }
                return .init(
                    status: .movedPermanently,
                    headers: [IETF.RFC.`9110`.Field(name: .init(unchecked: "Location"), value: .init(unchecked: location))],
                    content: nil
                )
            }
            let client = try GitHub.client(token: "t", agent: "a", version: .init("2022-11-28"), over: http)
            let answer = try await client.send(.init(method: method, target: .init(unchecked: "/repos/o/old/actions/runs?per_page=1")))
            return (await asked.targets, answer.status)
        }

        @Test func `a read of a renamed repository is asked again at the address GitHub gives`() async throws {
            let sent = try await Self.sent(to: "https://api.github.com/repositories/7/actions/runs?per_page=1")
            #expect(
                sent.asked == [
                    "https://api.github.com/repos/o/old/actions/runs?per_page=1", "https://api.github.com/repositories/7/actions/runs?per_page=1",
                ]
            )
            #expect(sent.status == .ok)
        }

        @Test func `an address outside GitHub's API never gets the token, and a write is not sent twice`() async throws {
            let outside = try await Self.sent(to: "https://api.github.com.example/repositories/7")
            let written = try await Self.sent(to: "https://api.github.com/repositories/7", method: .post)
            #expect(outside.asked.count == 1)
            #expect(outside.status == .movedPermanently)
            #expect(written.asked.count == 1)
        }
    }
#endif
