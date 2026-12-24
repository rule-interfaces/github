#if Identity
    import Byte
    public import GitHub_API
    public import HTTP
    public import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_7517
    import IETF_RFC_7519
    import IETF_RFC_9110
    import IETF_RFC_9111
    public import Time

    extension GitHub.API.Workflow.Identity {
        public actor Keys {
            let client: HTTP.Client
            let now: @Sendable () -> Time.Instant
            var held: Held?

            public init(over client: HTTP.Client, now: @escaping @Sendable () -> Time.Instant) {
                self.client = client
                self.now = now
            }
        }
    }

    extension GitHub.API.Workflow.Identity.Keys {
        static let address = GitHub.API.Workflow.Identity.issuer + "/.well-known/jwks"

        static let lifetime: Int64 = 3600

        static let pause: Int64 = 60

        public func identity(
            of token: String,
            audience: String
        ) async throws(GitHub.API.Workflow.Identity.Failure) -> GitHub.API.Workflow.Identity {
            let read: IETF.RFC.`7519`.JWT
            do throws(IETF.RFC.`7519`.JWT.Error) {
                read = try IETF.RFC.`7519`.JWT(token)
            } catch {
                throw .unreadable
            }
            guard let identifier = read.header.identifier else { throw .unknown }
            let keys = try await keys(holding: identifier)
            return try GitHub.API.Workflow.Identity(checking: read, against: keys, audience: audience, at: now())
        }

        func keys(holding identifier: String) async throws(GitHub.API.Workflow.Identity.Failure) -> IETF.RFC.`7517`.Key.Set {
            let moment = now().seconds
            if let held, moment < held.stale, held.keys.key(identifier: identifier) != nil || moment < held.read + Self.pause {
                return held.keys
            }
            let fresh = try await fetch(at: moment)
            keep(fresh)
            return fresh.keys
        }

        func keep(_ fresh: Held) {
            if let held, held.read > fresh.read { return }
            held = fresh
        }

        func fetch(at moment: Int64) async throws(GitHub.API.Workflow.Identity.Failure) -> Held {
            let response: IETF.RFC.`9110`.Message.Response<[Byte]>
            do throws(HTTP.Client.Error) {
                response = try await client.send(
                    .init(method: .get, target: .resource(IETF.RFC.`3986`.URI(unchecked: Self.address)), headers: [])
                )
            } catch {
                throw .keys(.unreachable)
            }
            guard response.status.isSuccessful else { throw .keys(.refused(nil, response.status)) }
            do throws(IETF.RFC.`7517`.Error) {
                let keys = try IETF.RFC.`7517`.Key.Set(response.content ?? [])
                return Held(keys: keys, read: moment, stale: moment + Self.lifetime(of: response))
            } catch {
                throw .keys(.unreadable)
            }
        }

        static func lifetime(of response: IETF.RFC.`9110`.Message.Response<[Byte]>) -> Int64 {
            guard let field = response.headers[.cacheControl].first else { return lifetime }
            var text = [Byte](utf8: field.text)[...]
            let control = IETF.RFC.`9111`.Cache.Control.coder.parse(&text)
            return control.maxAge.map { Int64($0) } ?? lifetime
        }
    }
#endif
