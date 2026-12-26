#if App && HTTPClient
    import Byte
    import GitHub_API
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import JSON

    extension GitHub.API.Owner.Tokens {
        func installing(_ app: GitHub.API.App.Tokens, _ client: HTTP.Client, deleting: Bool) -> HTTP.Client {
            HTTP.Client { [self] request throws(HTTP.Client.Error) in
                var bare = request
                bare.headers.remove(.authorization)
                guard let parts = Asked.parts(of: request) else { return try await client.send(bare) }
                guard let asked = Asked(request, parts: parts, deleting: deleting) else {
                    return Self.refusal("there is no permission for \(request.method) /\(parts.joined(separator: "/"))")
                }
                var absent: IETF.RFC.`9110`.Message.Response<[Byte]>?
                for owner in candidates(asked) {
                    let token: String
                    if let own = own[owner], !installed.contains(owner) {
                        token = own
                    } else if !reached.contains(owner), owners.contains(owner) {
                        return Self.refusal("no call is made to \(owner.underlying): \(variable(owner)) is not set")
                    } else {
                        let installation = installed.contains(owner) ? owner : control
                        do throws(GitHub.API.Failure) {
                            token = try await app.token(for: installation, permissions: asked.permissions).value
                        } catch {
                            if error == .unreachable { throw .unreachable }
                            return Self.refusal("there is no token for \(installation.underlying): \(error)")
                        }
                    }
                    let answer = try await client.send(try Self.bearing(token, bare))
                    guard asked.elsewhere, answer.status == .notFound else { return answer }
                    absent = absent ?? answer
                }
                return absent ?? Self.refusal("there is no token for this call")
            }
        }

        func candidates(_ asked: Asked) -> [Login] {
            let first = asked.owner ?? control
            return [first] + (asked.elsewhere ? reached.filter { $0 != first } : [])
        }

        static func refusal(_ reason: String) -> IETF.RFC.`9110`.Message.Response<[Byte]> {
            let text = JSON.object([("message", .string(reason))]).serialize()
            return .init(status: .forbidden, headers: [], content: text.utf8.map(Byte.init(bitPattern:)))
        }
    }
#endif
