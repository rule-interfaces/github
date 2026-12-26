#if App && HTTPClient
    public import Byte
    public import GitHub_API
    public import HTTP_Client
    public import HTTP
    import IETF_RFC_9110

    extension GitHub.API.Owner {
        public struct Tokens: Sendable {
            public typealias Login = GitHub.API.Owner.Login

            public let owners: [Login]
            public let installed: [Login]
            let control: Login
            let prefix: String
            let identity: String
            let shared: String?
            let own: [Login: String]
            public let app: GitHub.API.App.Tokens?

            public init(
                owners: [Login],
                installed: [Login],
                control: Login,
                prefix: String,
                identity: String,
                shared: String?,
                app: GitHub.API.App.Tokens? = nil,
                setting: (String) -> String?
            ) {
                var own: [Login: String] = [:]
                for owner in owners {
                    guard let token = setting(Self.variable(owner, prefix: prefix)), Self.sendable(token) else { continue }
                    own[owner] = token
                }
                self.owners = owners
                self.installed = installed
                self.control = control
                self.prefix = prefix
                self.identity = identity
                self.shared = shared
                self.own = own
                self.app = app
            }
        }
    }

    extension GitHub.API.Owner.Tokens {
        public func variable(_ owner: Login) -> String {
            Self.variable(owner, prefix: prefix)
        }

        static func variable(_ owner: Login, prefix: String) -> String {
            prefix + owner.underlying.uppercased().replacing("-", with: "_")
        }

        static func sendable(_ token: String) -> Bool {
            !token.isEmpty && token.utf8.allSatisfy { $0 > 0x20 && $0 < 0x7F }
        }

        static var unsent: String { "unsent" }

        public var primary: String? { app == nil ? shared ?? own[control] : Self.unsent }

        public var reached: [Login] {
            app == nil ? owners : owners.filter { installed.contains($0) || own[$0] != nil }
        }

        public var missing: [Login] { owners.filter { own[$0] == nil } }

        public var announcement: String {
            guard app == nil else {
                let others = owners.filter { !installed.contains($0) }.map { owner in
                    own[owner] == nil
                        ? "\(owner.underlying) is not called: \(variable(owner)) is not set"
                        : "\(owner.underlying) is called with \(variable(owner))"
                }
                let called = "\(Self.listed(installed)) are called as the App of \(identity)"
                return "github: " + ([called] + others).joined(separator: "; ")
            }
            let missing = missing
            guard !missing.isEmpty else { return "github: each of \(Self.listed(owners)) has a token of its own" }
            let none = "github: no token of its own for \(Self.listed(missing)) (\(missing.map(variable).joined(separator: ", ")))"
            if shared != nil { return "\(none); the shared token serves them" }
            guard own[control] != nil else { return "\(none), and no shared token; no GitHub call is made" }
            return "\(none), and no shared token; the token of \(control.underlying) serves them, which reads only what is public there"
        }

        static func listed(_ owners: [Login]) -> String {
            owners.map(\.underlying).joined(separator: ", ")
        }

        public func token(for owner: Login?) -> String? {
            owner.flatMap { own[Login($0.underlying.lowercased())] } ?? primary
        }

        public func authorizing(_ client: HTTP.Client, deleting: Bool = false) -> HTTP.Client {
            if let app { return installing(app, client, deleting: deleting) }
            guard !own.isEmpty else { return client }
            return client.prepared { request throws(HTTP.Client.Error) in
                guard let parts = Asked.parts(of: request), let token = token(for: Asked.owner(parts, of: request)) else { return request }
                return try Self.bearing(token, request)
            }
        }

        static func bearing(
            _ token: String,
            _ request: IETF.RFC.`9110`.Message.Request<[Byte]>
        ) throws(HTTP.Client.Error) -> IETF.RFC.`9110`.Message.Request<[Byte]> {
            var request = request
            do throws(IETF.RFC.`9110`.Field.Error) {
                let field = IETF.RFC.`9110`.Field(name: .authorization, value: try .init("Bearer \(token)"))
                request.headers.remove(.authorization)
                request.headers.append(field)
            } catch {
                throw .malformed
            }
            return request
        }
    }
#endif
