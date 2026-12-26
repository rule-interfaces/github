#if App && Git && HTTPClient
    import Byte
    import Git
    import GitHub_API
    @testable import GitHub_API_App
    import GitHub_API_HTTP_Client
    import GitHub_API_Test_Support
    import HTTP
    import HTTP_Client
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110
    import JSON
    import Synchronization
    import Testing

    @Suite struct `GitHub.API.Owner.Tokens.Asked Tests` {
        typealias Tokens = GitHub.API.Owner.Tokens

        static let key = `GitHub.App.Tokens Tests`.pkcs1

        static let reading = ["actions": "read", "contents": "read", "issues": "read", "metadata": "read"]

        struct Call: Sendable, Equatable {
            let line: String
            let owner: String
            let permissions: [String: String]
        }

        final class Stand: Sendable {
            struct State {
                var minted: [String: (owner: String, permissions: [String: String])] = [:]
                var calls: [Call] = []
                var bearers: [String] = []
                var assertions: [String] = []
            }

            // SAFETY: a Mutex, not an actor: the answering closure is synchronous, and each lock is held for one answer.
            let state = Mutex(State())
            let refusing: Bool
            let holder: String?

            init(refusing: Bool = false, holder: String? = nil) {
                self.refusing = refusing
                self.holder = holder
            }

            static let owners = ["acme", "acme-interfaces", "acme-works", "acme-forks", "acme-law"]

            var client: HTTP.Client {
                .answered { [self] request in
                    let path = (request.target.reference.map { String($0) } ?? "").replacing("https://api.github.com", with: "")
                    let bearer = String((request.headers[.authorization].first?.text ?? "").replacing("Bearer ", with: ""))
                    return state.withLock { state in
                        if path.hasSuffix("/installation") {
                            state.assertions.append(bearer)
                            guard !refusing, let index = Self.owners.firstIndex(where: { path == "/orgs/\($0)/installation" }) else {
                                return Self.answer(.notFound, #"{"message":"Not Found"}"#)
                            }
                            return Self.answer(.ok, GitHub.Example.text(#"{"id":\#(index + 1)}"#, of: GitHub.Installation.self))
                        }
                        if path.hasPrefix("/app/installations/") {
                            state.assertions.append(bearer)
                            let index = path.split(separator: "/").compactMap { Int($0) }.first ?? 1
                            let token = "ghs_invented\(state.minted.count)"
                            state.minted[token] = (Self.owners[index - 1], Self.permissions(request.content))
                            return Self.answer(.created, #"{"token":"\#(token)","expires_at":"2099-01-01T00:00:00Z"}"#)
                        }
                        state.bearers.append(bearer)
                        let login = state.minted[bearer]
                        state.calls.append(.init(line: "\(request.method) \(path)", owner: login?.owner ?? bearer, permissions: login?.permissions ?? [:]))
                        if let holder, holder != login?.owner { return Self.answer(.notFound, #"{"message":"Not Found"}"#) }
                        return request.method == .get || path == "/graphql" ? Self.answer(.ok, "{}") : .init(status: .noContent, headers: [], content: [])
                    }
                }
            }

            static func answer(_ status: IETF.RFC.`9110`.Status, _ body: String) -> IETF.RFC.`9110`.Message.Response<[Byte]> {
                .init(status: status, headers: [], content: [Byte](utf8: body))
            }

            static func permissions(_ content: [Byte]?) -> [String: String] {
                guard let content, let sent = try? JSON.parse(content), let asked = sent["permissions"].object else { return [:] }
                var levels: [String: String] = [:]
                for (name, level) in asked { levels[name] = String(level) }
                return levels
            }

            var calls: [Call] { state.withLock { $0.calls } }
        }

        static let owners: [GitHub.API.Owner.Login] = ["acme", "acme-interfaces", "acme-works", "acme-forks", "acme-law", "outsider"]

        static let installed: [GitHub.API.Owner.Login] = owners.filter { $0 != "outsider" }

        static func app(over github: Stand) throws -> GitHub.App.Tokens {
            try GitHub.App.Tokens(identity: "42", key: .init(pem: key), agent: "tests", version: "2022-11-28", over: github.client)
        }

        static func tokens(_ github: Stand, app: Bool = true, _ settings: [String: String] = [:]) throws -> Tokens {
            let app = app ? try Self.app(over: github) : nil
            return Tokens(owners: owners, installed: installed, control: "acme", prefix: "TOKEN_", identity: "APP", shared: "shared-invented", app: app) {
                settings[$0]
            }
        }

        static func client(_ tokens: Tokens, over github: Stand, deleting: Bool = false) throws -> HTTP.Client {
            try GitHub.client(
                token: try #require(tokens.primary),
                agent: "tests",
                version: "2022-11-28",
                over: tokens.authorizing(github.client, deleting: deleting)
            )
        }

        static func api(_ tokens: Tokens, over github: Stand, deleting: Bool = false) throws -> GitHub.Path {
            GitHub.Path(GitHub.API(over: try client(tokens, over: github, deleting: deleting)))
        }

        static func send(
            _ tokens: Tokens,
            over github: Stand,
            _ path: String,
            by method: IETF.RFC.`9110`.Method = .get,
            body: String? = nil
        ) async throws -> IETF.RFC.`9110`.Message.Response<[Byte]> {
            var headers = IETF.RFC.`9110`.Message.Headers()
            headers.append(.init(name: .authorization, value: try .init("Bearer shared-invented")))
            return try await tokens.authorizing(github.client).send(
                .init(
                    method: method,
                    target: .resource(try IETF.RFC.`3986`.URI("https://api.github.com" + path)),
                    headers: headers,
                    content: body.map { [Byte](utf8: $0) }
                )
            )
        }

        static let slug = GitHub.API.Repository.Slug(owner: "acme-works", name: "invented")

        @Test(arguments: [
            "/repos/acme-works/invented/actions/runs?branch=main", "/repos/acme-works/invented/actions/runs/7/jobs", "/repos/acme-works/invented/actions/jobs/7/logs",
            "/repos/acme-works/invented/commits/main", "/repos/acme-works/invented/compare/a...b", "/repos/acme-works/invented/branches",
            "/repos/acme-works/invented/issues/7", "/repos/acme-works/invented", "/orgs/acme-works/repos",
        ])
        func `a read asks for a token that only reads`(path: String) async throws {
            let github = Stand()
            _ = try await Self.send(try Self.tokens(github), over: github, path)
            #expect(github.calls == [.init(line: "GET \(path)", owner: "acme-works", permissions: Self.reading)])
        }

        @Test func `a query asks for a token that only reads, of the owner it names or else of acme`() async throws {
            let github = Stand()
            let api = GitHub.GraphQL(over: try Self.client(try Self.tokens(github), over: github))
            _ = try? await api.repositories(.init(owner: "acme-law"))
            _ = try? await api.authors(try #require(GitHub.GraphQL.Commit.Authors(nodes: ["C_invented"])))
            #expect(github.calls.map(\.owner) == ["acme-law", "acme"])
            #expect(github.calls.allSatisfy { $0.line == "POST /graphql" && $0.permissions == Self.reading })
        }

        @Test func `starting a workflow asks for actions, and nothing else`() async throws {
            let github = Stand()
            let api = try Self.api(try Self.tokens(github), over: github)
            _ = try await api.repos(Self.slug).actions.workflow(.text("ci.yml")).dispatches(ref: "refs/heads/main")
            #expect(github.calls.map(\.permissions) == [["actions": "write"]])
            #expect(github.calls.map(\.owner) == ["acme-works"])
        }

        @Test func `starting the failed jobs of a run again asks for actions, and nothing else`() async throws {
            let github = Stand()
            let api = try Self.api(try Self.tokens(github), over: github)
            try await api.repos(Self.slug).actions.run(7).rerunFailedJobs()
            #expect(github.calls == [.init(line: "POST /repos/acme-works/invented/actions/runs/7/rerun-failed-jobs", owner: "acme-works", permissions: ["actions": "write"])])
        }

        @Test func `adding an issue to the project asks for the organization's projects, and nothing else`() async throws {
            let github = Stand()
            let api = GitHub.GraphQL(over: try Self.client(try Self.tokens(github), over: github))
            _ = try? await api.add(.init(project: "PVT_invented", content: "I_invented"))
            #expect(github.calls == [.init(line: "POST /graphql", owner: "acme", permissions: ["organization_projects": "write"])])
        }

        @Test func `only the client of the pass that deletes branches gets a token that writes contents`() async throws {
            let github = Stand()
            let tokens = try Self.tokens(github)
            let other = try Self.api(tokens, over: github)
            await #expect(throws: GitHub.Failure.self) { try await other.repos(Self.slug).git.refs("heads/claude/merged").delete() }
            #expect(github.calls.isEmpty)
            let pass = try Self.api(tokens, over: github, deleting: true)
            try await pass.repos(Self.slug).git.refs("heads/claude/merged").delete()
            #expect(github.calls.map(\.permissions) == [["contents": "write"]])
            _ = try? await pass.repos(Self.slug).branch("main").get()
            #expect(github.calls.last?.permissions == Self.reading)
        }

        @Test func `a write the server has no use for is not sent`() async throws {
            let github = Stand()
            let tokens = try Self.tokens(github)
            let body = #"{"query":"mutation { deleteRef(input: {}) { clientMutationId } }"}"#
            for (method, path) in [
                (IETF.RFC.`9110`.Method.patch, "/repos/acme/one"), (.delete, "/repos/acme/one"), (.put, "/repos/acme/one/contents/a"),
                (.post, "/repos/acme/one/git/refs"), (.post, "/orgs/acme/repos"), (.post, "/graphql"),
                (.post, "/repos/acme/one/issues"), (.post, "/repos/acme/one/issues/7/comments"), (.patch, "/repos/acme/one/issues/7"),
                (.post, "/repos/acme/one/actions/runs/7/rerun"),
            ] {
                #expect(try await Self.send(tokens, over: github, path, by: method, body: body).status == .forbidden, "\(path)")
            }
            #expect(github.calls.isEmpty)
        }

        @Test func `with the App the old tokens reach none of the five organizations, and without it they do`() async throws {
            let settings = ["TOKEN_ACME_WORKS": "works-invented"]
            let github = Stand()
            let tokens = try Self.tokens(github, settings)
            for owner in Stand.owners {
                _ = try await Self.send(tokens, over: github, "/repos/\(owner)/a")
            }
            _ = try await Self.send(tokens, over: github, "/repositories/7")
            #expect(github.calls.map(\.owner) == Stand.owners + ["acme"])
            #expect(github.state.withLock { $0.bearers.allSatisfy { $0.hasPrefix("ghs_") } })

            let before = Stand()
            let old = try Self.tokens(before, app: false, settings)
            for owner in Stand.owners {
                _ = try await Self.send(old, over: before, "/repos/\(owner)/a")
            }
            #expect(before.state.withLock { $0.bearers } == ["shared-invented", "shared-invented", "works-invented", "shared-invented", "shared-invented"])
            #expect(before.state.withLock { $0.assertions.isEmpty })
        }

        @Test func `the App alone is enough to call GitHub`() throws {
            let app = try Self.app(over: Stand())
            let tokens = Tokens(owners: Self.owners, installed: Self.installed, control: "acme", prefix: "TOKEN_", identity: "APP", shared: nil, app: app) { _ in nil }
            #expect(tokens.primary != nil)
        }

        @Test func `outsider is called with its own token, and without one not at all`() async throws {
            let github = Stand()
            let without = try Self.tokens(github)
            #expect(try await Self.send(without, over: github, "/repos/outsider/notes").status == .forbidden)
            #expect(github.calls.isEmpty)
            #expect(!without.reached.contains("outsider"))
            #expect(without.announcement.contains("outsider is not called: TOKEN_OUTSIDER is not set"))

            let with = try Self.tokens(github, ["TOKEN_OUTSIDER": "own-invented"])
            #expect(try await Self.send(with, over: github, "/repos/outsider/notes").status == .ok)
            #expect(github.state.withLock { $0.bearers } == ["own-invented"])
            #expect(with.reached == Self.owners)
            #expect(with.announcement.contains("outsider is called with TOKEN_OUTSIDER"))
        }

        @Test(arguments: ["/repos/acme/invented-host", "/repositories/7", "/repositories/7/issues/12"])
        func `a private repository that moved is found with its new owner's token`(path: String) async throws {
            let github = Stand(holder: "acme-works")
            #expect(try await Self.send(try Self.tokens(github), over: github, path).status == .ok)
            #expect(github.calls.first?.owner == "acme")
            #expect(github.calls.last?.owner == "acme-works")
        }

        @Test func `a repository that no owner's token finds is not found`() async throws {
            let github = Stand(holder: "nobody")
            #expect(try await Self.send(try Self.tokens(github), over: github, "/repos/acme/gone").status == .notFound)
            #expect(github.calls.count == 5)
        }

        @Test func `an owner without an installation is refused, never not found`() async throws {
            let github = Stand(refusing: true)
            #expect(try await Self.send(try Self.tokens(github), over: github, "/repos/acme/one").status == .forbidden)
            #expect(github.calls.isEmpty)
        }

        @Test func `no token and no key is in the start line or in an error`() async throws {
            var texts: [String] = []
            var secrets = ["shared-invented", "own-invented"] + Self.key.split(separator: "\n").dropFirst().dropLast().map { String($0) }
            for refusing in [false, true] {
                let github = Stand(refusing: refusing, holder: "nobody")
                let tokens = try Self.tokens(github, ["TOKEN_OUTSIDER": "own-invented"])
                let api = try Self.api(tokens, over: github)
                texts.append(tokens.announcement)
                do throws(GitHub.Failure) {
                    _ = try await api.repos(Self.slug).get()
                    Issue.record("the call was answered")
                } catch {
                    texts += ["\(error)", String(reflecting: error)]
                }
                let answer = try await Self.send(tokens, over: github, "/repos/acme-works/invented", by: .delete)
                texts.append(String(decoding: (answer.content ?? []).map(\.bitPattern), as: UTF8.self))
                secrets += github.state.withLock { $0.assertions + $0.minted.keys }
            }
            #expect(texts.count == 8)
            #expect(secrets.contains { $0.hasPrefix("ghs_") })
            for secret in secrets where !secret.isEmpty {
                #expect(!texts.contains { $0.contains(secret) })
            }
        }
    }
#endif
