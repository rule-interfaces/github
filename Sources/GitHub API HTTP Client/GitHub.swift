#if HTTPClient
    internal import Byte
    public import GitHub_API
    public import HTTP
    public import HTTP_Client
    internal import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110

    extension GitHub {
        public static func client(
            token: String,
            agent: String,
            version: GitHub.API.Version,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let agent = IETF.RFC.`9110`.Field(name: .init(unchecked: "User-Agent"), value: try .init(agent))
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            let api =
                try client
                .origin(IETF.RFC.`3986`.URI(unchecked: "https://api.github.com"))
                .bearer(bearer)
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "Accept"), value: try .init("application/vnd.github+json")))
                .header(IETF.RFC.`9110`.Field(name: GitHub.API.Version.field, value: try .init(version.description)))
                .header(agent)
            let web =
                client
                .origin(IETF.RFC.`3986`.URI(unchecked: "https://github.com"))
                .header(agent)
            return HTTP.Client { request throws(HTTP.Client.Error) in
                guard request.target.reference?.hasPrefix("/login/oauth/") == true else {
                    let answer = try await api.send(request)
                    guard request.method == .get, let moved = moved(answer) else { return answer }
                    var again = request
                    again.target = moved
                    return try await api.send(again)
                }
                return try await web.send(request)
            }
        }

        static func moved(_ answer: IETF.RFC.`9110`.Message.Response<[Byte]>) -> IETF.RFC.`9110`.Target? {
            let host = "https://api.github.com"
            guard [301, 307, 308].contains(answer.status.code),
                let location = answer.headers[.init(unchecked: "Location")].first?.text, location.hasPrefix("\(host)/")
            else { return nil }
            return .init(unchecked: Swift.String(location.dropFirst(host.count)))
        }
    }
#endif
