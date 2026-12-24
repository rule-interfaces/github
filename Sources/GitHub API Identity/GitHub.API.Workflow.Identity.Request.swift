#if Identity
    import Byte
    public import GitHub_API
    public import HTTP
    public import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import JSON

    extension GitHub.API.Workflow.Identity {
        public struct Request: Sendable {
            let address: String
            let bearer: String

            public init(address: String, bearer: String) {
                self.address = address
                self.bearer = bearer
            }
        }
    }

    extension GitHub.API.Workflow.Identity.Request {
        public static let address = "ACTIONS_ID_TOKEN_REQUEST_URL"

        public static let bearer = "ACTIONS_ID_TOKEN_REQUEST_TOKEN"

        public func token(for audience: String, over client: HTTP.Client) async throws(GitHub.API.Failure) -> String {
            let resource: IETF.RFC.`3986`.URI
            do throws(IETF.RFC.`3986`.Error) {
                resource = try IETF.RFC.`3986`.URI(address).appendingQueryItem(name: "audience", value: audience)
            } catch {
                throw .unprintable
            }
            let authorized = try Self.authorized(client, by: bearer)
            let response: IETF.RFC.`9110`.Message.Response<[Byte]>
            do throws(HTTP.Client.Error) {
                response = try await authorized.send(.init(method: .get, target: .resource(resource), headers: []))
            } catch {
                throw .unreachable
            }
            guard response.status.isSuccessful else { throw .refused(nil, response.status) }
            do throws(JSON.Error) {
                let answer = try JSON.parse(String(decoding: (response.content ?? []).map(\.bitPattern), as: UTF8.self))
                let token = String(answer["value"])
                guard !token.isEmpty else { throw .typeMismatch(expected: "a token", got: "none") }
                return token
            } catch {
                throw .unreadable
            }
        }

        public func client(for audience: String, over client: HTTP.Client) async throws(GitHub.API.Failure) -> HTTP.Client {
            try Self.authorized(client, by: try await token(for: audience, over: client))
        }

        static func authorized(_ client: HTTP.Client, by bearer: String) throws(GitHub.API.Failure) -> HTTP.Client {
            let token: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                token = try IETF.RFC.`6750`.Bearer(token: bearer)
            } catch {
                throw .unprintable
            }
            do throws(IETF.RFC.`9110`.Field.Error) {
                return try client.bearer(token)
            } catch {
                throw .unprintable
            }
        }
    }
#endif
