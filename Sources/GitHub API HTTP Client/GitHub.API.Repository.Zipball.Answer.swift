#if HTTPClient
    public import Byte
    public import GitHub_API
    public import HTTP
    public import HTTP_Client
    import IETF_RFC_9110

    extension GitHub.API.Repository.Zipball.Answer {
        public func bytes(over http: HTTP.Client, agent: String) async throws(GitHub.API.Failure) -> [Byte] {
            switch self {
            case .bytes(let bytes):
                return bytes

            case .moved(let location):
                var headers = IETF.RFC.`9110`.Message.Headers()
                let field: IETF.RFC.`9110`.Field.Value
                do throws(IETF.RFC.`9110`.Field.Error) {
                    field = try .init(agent)
                } catch {
                    throw .unprintable
                }
                headers.append(IETF.RFC.`9110`.Field(name: .init(unchecked: "User-Agent"), value: field))
                let response: IETF.RFC.`9110`.Message.Response<[Byte]>
                do throws(HTTP.Client.Error) {
                    response = try await http.send(.init(method: .get, target: .resource(location), headers: headers))
                } catch {
                    throw .unreachable
                }
                guard response.status.isSuccessful else { throw .refused(nil, response.status) }
                return response.content ?? []
            }
        }
    }
#endif
