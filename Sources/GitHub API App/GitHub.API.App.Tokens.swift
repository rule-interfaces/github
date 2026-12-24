#if App && HTTPClient
    public import File_System
    public import GitHub_API
    import GitHub_API_HTTP_Client
    public import HTTP
    public import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router_Interface
    import IETF_RFC_3339
    import IETF_RFC_8017
    import IETF_RFC_9110
    import Time

    extension GitHub.API.App {

        public actor Tokens {
            let identity: Swift.String
            let key: IETF.RFC.`8017`.PrivateKey
            let agent: Swift.String
            let version: GitHub.API.Version
            let owners: Swift.Set<GitHub.API.Owner.Login>?
            let cache: Cache?
            let client: HTTP.Client
            let now: @Sendable () -> Swift.Int64
            var held: [Held: Token] = [:]

            public init(
                identity: Swift.String,
                key: Key,
                agent: Swift.String,
                version: GitHub.API.Version,
                owners: [GitHub.API.Owner.Login]? = nil,
                directory: File.Directory? = nil,
                over client: HTTP.Client,
                now: @escaping @Sendable () -> Swift.Int64 = { GitHub.API.App.Clock.now() }
            ) throws(Error) {
                guard !identity.isEmpty, identity.allSatisfy(\.isNumber) else { throw .identity }
                if let owners {
                    for owner in owners { try GitHub.API.App.validate(owner.underlying) }
                    self.owners = Swift.Set(owners.map { GitHub.API.Owner.Login($0.underlying.lowercased()) })
                } else {
                    self.owners = nil
                }
                if let directory {
                    let cache = Cache(directory: directory, identity: identity)
                    try cache.prepare()
                    self.cache = cache
                } else {
                    self.cache = nil
                }
                self.identity = identity
                self.key = try key.signing()
                self.agent = agent
                self.version = version
                self.client = client
                self.now = now
            }
        }
    }

    extension GitHub.API.App.Tokens {

        public func token(
            for owner: GitHub.API.Owner.Login,
            permissions: [GitHub.API.Installation.Permission] = []
        ) async throws(GitHub.API.Failure) -> GitHub.API.App.Token {
            let owner = GitHub.API.Owner.Login(owner.underlying.lowercased())
            if let owners, !owners.contains(owner) {
                throw .refused(.init(message: "no token is minted for \(owner.underlying)"), .forbidden)
            }
            do throws(GitHub.API.App.Error) {
                try GitHub.API.App.validate(owner.underlying)
            } catch {
                throw .unprintable
            }
            guard permissions.allSatisfy(\.isWellFormed) else { throw .unprintable }
            let held = Held(owner: owner, permissions: Swift.Set(permissions).sorted())
            let moment = now()
            if let token = self.held[held], token.isUsable(at: moment) { return token }
            if let token = cache?.read(owner: owner, permissions: held.permissions, at: moment) {
                self.held[held] = token
                return token
            }
            let assertion: GitHub.API.App.Assertion
            do throws(GitHub.API.App.Error) {
                assertion = try GitHub.API.App.Assertion(identity: identity, key: key, now: moment)
            } catch {
                throw .unprintable
            }
            let installations = GitHub.API.Installations(over: try authorized(by: assertion.compact))
            let installation = try await Self.installation(on: owner, asking: installations)
            let minted = try await installations.mint(installation: installation.id, permissions: .init(held.permissions))
            let token = GitHub.API.App.Token(value: minted.value, expires: Time.Instant(minted.expires).seconds)
            self.held = self.held.filter { $0.value.isUsable(at: moment) }
            self.held[held] = token
            do throws(GitHub.API.App.Error) {
                try cache?.write(token, owner: owner, permissions: held.permissions)
            } catch {
            }
            return token
        }

        public func client(
            for owner: GitHub.API.Owner.Login,
            permissions: [GitHub.API.Installation.Permission] = []
        ) async throws(GitHub.API.Failure) -> HTTP.Client {
            try authorized(by: try await token(for: owner, permissions: permissions).value)
        }

        func authorized(by token: Swift.String) throws(GitHub.API.Failure) -> HTTP.Client {
            do throws(IETF.RFC.`9110`.Field.Error) {
                return try GitHub.client(token: token, agent: agent, version: version, over: client)
            } catch {
                throw .unprintable
            }
        }

        static func installation(
            on owner: GitHub.API.Owner.Login,
            asking installations: GitHub.API.Installations
        ) async throws(GitHub.API.Failure) -> GitHub.API.Installation {
            do throws(GitHub.API.Failure) {
                return try await installations.organization(.init(owner.underlying))
            } catch {
                guard case .refused(_, .notFound) = error else { throw error }
                return try await installations.user(.init(owner.underlying))
            }
        }
    }
#endif
