#if App && HTTPClient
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

    extension GitHub.App {

        public actor Tokens {
            let identity: Swift.String
            let key: IETF.RFC.`8017`.PrivateKey
            let agent: Swift.String
            let version: GitHub.Version
            let client: HTTP.Client
            let now: @Sendable () -> Swift.Int64
            var held: [GitHub.Owner.Login: Token] = [:]

            public init(
                identity: Swift.String,
                key: Key,
                agent: Swift.String,
                version: GitHub.Version,
                over client: HTTP.Client,
                now: @escaping @Sendable () -> Swift.Int64 = { GitHub.App.Clock.now() }
            ) throws(Error) {
                guard !identity.isEmpty, identity.allSatisfy(\.isNumber) else { throw .identity }
                self.identity = identity
                self.key = try key.signing()
                self.agent = agent
                self.version = version
                self.client = client
                self.now = now
            }
        }
    }

    extension GitHub.App.Tokens {

        public func token(for owner: GitHub.Owner.Login) async throws(GitHub.Failure) -> GitHub.App.Token {
            let owner = GitHub.Owner.Login(owner.underlying.lowercased())
            let moment = now()
            if let token = held[owner], token.isUsable(at: moment) { return token }
            let assertion: GitHub.App.Assertion
            do throws(GitHub.App.Error) {
                assertion = try GitHub.App.Assertion(identity: identity, key: key, now: moment)
            } catch {
                throw .unprintable
            }
            let installations = GitHub.Installations(over: try authorized(by: assertion.compact))
            let installation = try await Self.installation(on: owner, asking: installations)
            let minted = try await installations.mint(installation: installation.id)
            let token = GitHub.App.Token(value: minted.value, expires: Time.Instant(minted.expires).seconds)
            held = held.filter { $0.value.isUsable(at: moment) }
            held[owner] = token
            return token
        }

        public func client(for owner: GitHub.Owner.Login) async throws(GitHub.Failure) -> HTTP.Client {
            try authorized(by: try await token(for: owner).value)
        }

        func authorized(by token: Swift.String) throws(GitHub.Failure) -> HTTP.Client {
            do throws(IETF.RFC.`9110`.Field.Error) {
                return try GitHub.client(token: token, agent: agent, version: version, over: client)
            } catch {
                throw .unprintable
            }
        }

        static func installation(
            on owner: GitHub.Owner.Login,
            asking installations: GitHub.Installations
        ) async throws(GitHub.Failure) -> GitHub.Installation {
            do throws(GitHub.Failure) {
                return try await installations.organization(.init(owner.underlying))
            } catch {
                guard case .refused(_, .notFound) = error else { throw error }
                return try await installations.user(.init(owner.underlying))
            }
        }
    }
#endif
