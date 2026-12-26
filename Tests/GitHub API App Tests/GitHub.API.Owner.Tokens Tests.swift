#if App && HTTPClient
    import Byte
    import GitHub_API
    @testable import GitHub_API_App
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `GitHub.API.Owner.Tokens Tests` {
        typealias Tokens = GitHub.API.Owner.Tokens

        static let owners: [GitHub.API.Owner.Login] = ["acme", "acme-interfaces", "acme-works", "acme-forks", "acme-law", "outsider"]

        static let installed: [GitHub.API.Owner.Login] = owners.filter { $0 != "outsider" }

        static func tokens(shared: Swift.String?, _ settings: [Swift.String: Swift.String]) -> Tokens {
            Tokens(owners: owners, installed: installed, control: "acme", prefix: "TOKEN_", identity: "APP", shared: shared) { settings[$0] }
        }

        static func sent(_ tokens: Tokens, to address: Swift.String, body: Swift.String? = nil) async throws -> Swift.String? {
            // SAFETY: the answering closure is Sendable and synchronous, so no actor can own what it saw.
            let seen = Mutex<Swift.String?>(nil)
            let client = tokens.authorizing(
                HTTP.Client.answered { request in
                    seen.withLock { $0 = request.headers[.authorization].first?.text }
                    return .init(status: .ok)
                }
            )
            var headers = IETF.RFC.`9110`.Message.Headers()
            headers.append(.init(name: .authorization, value: try .init("Bearer before")))
            _ = try await client.send(
                .init(
                    method: body == nil ? .get : .post,
                    target: .resource(try IETF.RFC.`3986`.URI(address)),
                    headers: headers,
                    content: body.map { $0.utf8.map { Byte($0) } }
                )
            )
            return seen.withLock { $0 }
        }

        @Test func `without a token of an owner's own, every request is sent as it was`() async throws {
            let tokens = Self.tokens(shared: "shared-invented", [:])
            #expect(tokens.primary == "shared-invented")
            #expect(tokens.missing == Self.owners)
            #expect(tokens.announcement.contains("the shared token serves them"))
            #expect(!tokens.announcement.contains("shared-invented"))
            #expect(try await Self.sent(tokens, to: "https://api.github.com/repos/acme-works/invented") == "Bearer before")
        }

        @Test func `an owner with a token of its own is called with it, by path and by a query's owner`() async throws {
            let tokens = Self.tokens(shared: "shared-invented", ["TOKEN_ACME_WORKS": "works-invented"])
            for address in [
                "https://api.github.com/repos/acme-works/invented/issues?page=2",
                "https://api.github.com/repos/Acme-Works/invented",
                "https://api.github.com/orgs/acme-works/repos",
                "https://api.github.com/users/acme-works/installation",
            ] {
                #expect(try await Self.sent(tokens, to: address) == "Bearer works-invented", "\(address)")
            }
            let query = #"{"query":"query","variables":{"owner":"acme-works"}}"#
            #expect(try await Self.sent(tokens, to: "https://api.github.com/graphql", body: query) == "Bearer works-invented")
        }

        @Test func `in a mix, an owner without its own token and a request that names none take the shared one`() async throws {
            let tokens = Self.tokens(
                shared: "shared-invented",
                ["TOKEN_ACME": "codes-invented", "TOKEN_ACME_WORKS": "works-invented"]
            )
            #expect(tokens.missing == ["acme-interfaces", "acme-forks", "acme-law", "outsider"])
            #expect(try await Self.sent(tokens, to: "https://api.github.com/repos/acme/one") == "Bearer codes-invented")
            #expect(try await Self.sent(tokens, to: "https://api.github.com/repos/acme-forks/a") == "Bearer shared-invented")
            #expect(try await Self.sent(tokens, to: "https://api.github.com/repositories/7") == "Bearer shared-invented")
            #expect(try await Self.sent(tokens, to: "https://api.github.com/graphql", body: #"{"variables":{"ids":[]}}"#) == "Bearer shared-invented")
            #expect(try await Self.sent(tokens, to: "https://example.com/repos/acme-works/invented") == "Bearer before")
            for value in ["shared-invented", "codes-invented", "works-invented"] {
                #expect(!tokens.announcement.contains(value))
            }
        }

        @Test func `without the shared token, the token of acme takes its place`() async throws {
            let tokens = Self.tokens(shared: nil, ["TOKEN_ACME": "codes-invented"])
            #expect(tokens.primary == "codes-invented")
            #expect(try await Self.sent(tokens, to: "https://api.github.com/repos/outsider/notes") == "Bearer codes-invented")
            #expect(tokens.announcement.contains("the token of acme serves them"))
            #expect(Self.tokens(shared: nil, [:]).primary == nil)
            #expect(Self.tokens(shared: nil, [:]).announcement.contains("no GitHub call is made"))
        }

        @Test func `with every owner's token set, each owner is called with its own and the start line names no value`() async throws {
            var settings: [Swift.String: Swift.String] = [:]
            for owner in Self.owners { settings["TOKEN_" + owner.underlying.uppercased().replacing("-", with: "_")] = "\(owner.underlying)-invented" }
            let tokens = Self.tokens(shared: "shared-invented", settings)
            #expect(tokens.missing.isEmpty)
            #expect(tokens.announcement == "github: each of \(Self.owners.map(\.underlying).joined(separator: ", ")) has a token of its own")
            for owner in Self.owners.map(\.underlying) {
                #expect(try await Self.sent(tokens, to: "https://api.github.com/repos/\(owner)/a") == "Bearer \(owner)-invented", "\(owner)")
            }
        }

        @Test func `a token set for an organization that nobody named is not read, and a call to it carries the shared one`() async throws {
            let settings = ["TOKEN_SOMEONE_ELSE": "else-invented"]
            let tokens = Self.tokens(shared: "shared-invented", settings)
            #expect(tokens.token(for: "someone-else") == "shared-invented")
            #expect(try await Self.sent(tokens, to: "https://api.github.com/repos/someone-else/a") == "Bearer before")
            #expect(!tokens.announcement.contains("someone-else"))
            let own = Self.tokens(shared: nil, ["TOKEN_ACME": "codes-invented"])
            #expect(try await Self.sent(own, to: "https://api.github.com/repos/someone-else/a") == "Bearer codes-invented")
        }

        @Test func `a value that no header can hold counts as no token`() {
            let tokens = Self.tokens(shared: "shared-invented", ["TOKEN_OUTSIDER": "two words"])
            #expect(tokens.missing.contains("outsider"))
        }
    }
#endif
