#if App && Git && HTTPClient
    import Byte
    import Cardinal
    import File_System
    import Git
    import Git_Hosting
    import GitHub_API_Test_Support
    @testable import GitHub_API_App
    import HTTP
    import HTTP_Client
    import IETF_RFC_3339
    import IETF_RFC_4648
    import IETF_RFC_8017
    import IETF_RFC_9110
    import JSON
    import Synchronization
    import Testing

    @Suite
    struct `GitHub.App.Tokens Tests` {
        static let pkcs1 = armoured(
            "RSA PRIVATE KEY",
            """
            MIIEogIBAAKCAQEAp2vK+1NHJR8/UeQeWvGJLabevSptl7E0ujoyqLaZCmd+gPSA
            JQScDqOHmQqAWDZouvBj53fUK/dARCpPb16I8AkvdHAma/7nBOuinuZO1q2SZwJT
            8tNnDwamMXgr5f2JmE0Lic5s4+E/8gnGDFWMnrhk+aNAL3ZWjKbs2Yh/ojSfFvP2
            cuz0LlQ956qnyCG75S/vstpcQw+VfZNCrVTWv9DHONu2puOWK+Ir9pydWASY7NkJ
            Hg7zKDzC95qSYLOTw+2zPL7ILhQUNHcAY6v5/1sJKTvzirfq0XwQQlBzZ7Kf6kEA
            2I/uyFAfjNgAT6OiE+9koEV2xEhoEAT/gV8ADwIDAQABAoIBADr3dcoYNj4mZ8xl
            fqWEXc70742LxIbBdLNErTQMABIQipdLxliDa52iTi+Cadrn6vIwmddcNp/3mSyJ
            BGpSzwNQEOU/XOD7qg1rGt9BebIV9zMNuFiVyb4alu1kiH2cU1qPhElYqbSHUNjk
            RVtxxDHg+zuLmp883FX0swYZE+8ibJiOpW0B22/0zYONIzCjovTPkUQljus0i87F
            Yn1rgrXfzHD7FgkvTp6Fc+KWCQAkNDLkFeI3VdOrnAlrXJW13Jm3qxcZjEaum28D
            mOnPgJv+7ii0TxNVPTgWIYTDBKtOKaWywU4gIimUoHQs2A7rZgx3ci/rsDG6uHoc
            ZMsdmRECgYEA1uiR6mcvS5/Hg9v+D0BmM8WNwv68rZkN+kULflNGVVUtENqGn58i
            TClFcNao3RcGi/upX5AtrzjPzaMEv8+faDb5bc+n+XWKk+w1/YFE73Uqpm63Ehpd
            FG2YOR8L8Gw3UlnNoDNfDCuVt/LDPjJNcm3MqnJgpEuBIeSq/U8ymTECgYEAx27K
            Di3aQZwjflAeVVWcOjCsjJAx/REIhW4B4LOf8P1kE4V1vDB1oBNY4/XNkgmDwXVF
            0BdEvhUEob1mCdSkxavFqjQ0HxkJxjletRFd50KtEKgA6lZqdUQHOVR+OmmhXduk
            D1Xh44qdKIPQNE/nrHWJVhZtadJA0d/nP8Vs3T8CgYB2JjpCQiQwUVFg3stYGzGU
            +OEs+NtGHUUf+GGPO70JIOC7yUgF7Xjvoij5FiqUEhqZTuwZC6zyDivAhAUSZtTe
            eIq8olNYxBRBqrUr/6ukcifWhDvFihTuLCpqDPWFYhkv/wsbLeLtT/Dpxl8sjH8j
            j9XbRzJ2YMRHm+2dgbLxoQKBgCW03cEWjEiRY+iS71lFCXe7EjS1Yq4tVUYdCX/Z
            lmjzD8PdHOiK5QJyBgF7zPVKlT2zlZKFg7rIsIqAC9XZ/ZleI85NdnlWu5Fd8Xkc
            onuCEMSwbxPfaNtpFFCTmBYlOJxNVdSMcVwbLiGl4myxmuTxiBjdvqweU6Eay1c0
            VaPzAoGAETNAvcRdjOEbc02oAK/lw+ca1dGJ4nDbumsMdLjC19P9ASH1qegP1GwW
            rp7FsM8mqp3Y7mqOO5Yhwnd/vJ963q2Bjdjfj/UyCKqt7EFWvJM6UClItOBzHNL9
            j0sgFTr1YlbE//v0vVf42T3K5HKagDsOkES/bHMsnpxJYKJMkzc=
            """
        )

        static let pkcs8 = armoured(
            "PRIVATE KEY",
            """
            MIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQCna8r7U0clHz9R
            5B5a8Yktpt69Km2XsTS6OjKotpkKZ36A9IAlBJwOo4eZCoBYNmi68GPnd9Qr90BE
            Kk9vXojwCS90cCZr/ucE66Ke5k7WrZJnAlPy02cPBqYxeCvl/YmYTQuJzmzj4T/y
            CcYMVYyeuGT5o0AvdlaMpuzZiH+iNJ8W8/Zy7PQuVD3nqqfIIbvlL++y2lxDD5V9
            k0KtVNa/0Mc427am45Yr4iv2nJ1YBJjs2QkeDvMoPML3mpJgs5PD7bM8vsguFBQ0
            dwBjq/n/WwkpO/OKt+rRfBBCUHNnsp/qQQDYj+7IUB+M2ABPo6IT72SgRXbESGgQ
            BP+BXwAPAgMBAAECggEAOvd1yhg2PiZnzGV+pYRdzvTvjYvEhsF0s0StNAwAEhCK
            l0vGWINrnaJOL4Jp2ufq8jCZ11w2n/eZLIkEalLPA1AQ5T9c4PuqDWsa30F5shX3
            Mw24WJXJvhqW7WSIfZxTWo+ESViptIdQ2ORFW3HEMeD7O4uanzzcVfSzBhkT7yJs
            mI6lbQHbb/TNg40jMKOi9M+RRCWO6zSLzsVifWuCtd/McPsWCS9OnoVz4pYJACQ0
            MuQV4jdV06ucCWtclbXcmberFxmMRq6bbwOY6c+Am/7uKLRPE1U9OBYhhMMEq04p
            pbLBTiAiKZSgdCzYDutmDHdyL+uwMbq4ehxkyx2ZEQKBgQDW6JHqZy9Ln8eD2/4P
            QGYzxY3C/rytmQ36RQt+U0ZVVS0Q2oafnyJMKUVw1qjdFwaL+6lfkC2vOM/NowS/
            z59oNvltz6f5dYqT7DX9gUTvdSqmbrcSGl0UbZg5HwvwbDdSWc2gM18MK5W38sM+
            Mk1ybcyqcmCkS4Eh5Kr9TzKZMQKBgQDHbsoOLdpBnCN+UB5VVZw6MKyMkDH9EQiF
            bgHgs5/w/WQThXW8MHWgE1jj9c2SCYPBdUXQF0S+FQShvWYJ1KTFq8WqNDQfGQnG
            OV61EV3nQq0QqADqVmp1RAc5VH46aaFd26QPVeHjip0og9A0T+esdYlWFm1p0kDR
            3+c/xWzdPwKBgHYmOkJCJDBRUWDey1gbMZT44Sz420YdRR/4YY87vQkg4LvJSAXt
            eO+iKPkWKpQSGplO7BkLrPIOK8CEBRJm1N54iryiU1jEFEGqtSv/q6RyJ9aEO8WK
            FO4sKmoM9YViGS//Cxst4u1P8OnGXyyMfyOP1dtHMnZgxEeb7Z2BsvGhAoGAJbTd
            wRaMSJFj6JLvWUUJd7sSNLViri1VRh0Jf9mWaPMPw90c6IrlAnIGAXvM9UqVPbOV
            koWDusiwioAL1dn9mV4jzk12eVa7kV3xeRyie4IQxLBvE99o22kUUJOYFiU4nE1V
            1IxxXBsuIaXibLGa5PGIGN2+rB5ToRrLVzRVo/MCgYARM0C9xF2M4RtzTagAr+XD
            5xrV0YnicNu6awx0uMLX0/0BIfWp6A/UbBaunsWwzyaqndjuao47liHCd3+8n3re
            rYGN2N+P9TIIqq3sQVa8kzpQKUi04HMc0v2PSyAVOvViVsT/+/S9V/jZPcrkcpqA
            Ow6QRL9scyyenElgokyTNw==
            """
        )

        static func armoured(_ label: String, _ body: String) -> String {
            "-----BEGIN \(label)-----\n\(body)\n-----END \(label)-----\n"
        }

        final class Fake: Sendable {
            // SAFETY: each lock is held for one read or write by the fake's concurrent answers, and guards only the value it holds.
            let asked = Mutex<[String]>([])
            // SAFETY: as `asked`.
            let bearers = Mutex<[String]>([])
            // SAFETY: as `asked`.
            let bodies = Mutex<[String]>([])
            // SAFETY: as `asked`.
            let expiry = Mutex("2026-12-22T20:00:00Z")

            var client: HTTP.Client {
                HTTP.Client.answered { [self] request in
                    let address = request.target.reference.map { String($0) } ?? "\(request.target)"
                    let path = address.replacing("https://api.github.com", with: "")
                    let bearer = String(request.headers[.authorization].first?.text.dropFirst("Bearer ".count) ?? "")
                    asked.withLock { $0.append("\(request.method) \(path)") }
                    bearers.withLock { $0.append(bearer) }
                    if let content = request.content {
                        bodies.withLock { $0.append(String(decoding: content.map(\.bitPattern), as: UTF8.self)) }
                    }
                    switch "\(request.method) \(path)" {
                    case "GET /orgs/quill/installation": return Self.response(.ok, Self.filled(#"{"id":7}"#, GitHub.Installation.self))
                    case "GET /users/ada/installation": return Self.response(.ok, Self.filled(#"{"id":8}"#, GitHub.Installation.self))
                    case "POST /app/installations/7/access_tokens": return Self.response(.created, token("quill"))
                    case "POST /app/installations/8/access_tokens": return Self.response(.created, token("ada"))

                    case "GET /installation/repositories?per_page=100&page=1" where bearer == "ghs_quill":
                        return Self.response(.ok, #"{"total_count":2,"repositories":[\#(Self.summary(1, "ink", "public")),\#(Self.summary(2, "secret", "private"))]}"#)

                    case "GET /installation/repositories?per_page=100&page=1" where bearer == "ghs_ada":
                        return Self.response(.ok, #"{"total_count":1,"repositories":[\#(Self.summary(3, "engine", "public"))]}"#)

                    case "GET /repos/ada/engine/commits?per_page=100&page=1" where bearer == "ghs_ada":
                        return Self.response(
                            .ok,
                            "[\(Self.filled(#"{"sha":"\#(String(repeating: "a", count: 40))","commit":{"message":"m","author":{"name":"Ada"},"committer":{"date":"2026-12-01T10:00:00Z"}}}"#, GitHub.Commit.self))]"
                        )

                    default:
                        return Self.response(.notFound, #"{"message":"Not Found"}"#)
                    }
                }
            }

            func token(_ name: String) -> String {
                #"{"token":"ghs_\#(name)","expires_at":"\#(expiry.withLock { $0 })"}"#
            }

            static func summary(_ id: Int, _ name: String, _ visibility: String) -> String {
                filled(#"{"id":\#(id),"name":"\#(name)","visibility":"\#(visibility)"}"#, GitHub.Repository.self)
            }

            static func filled<Value: JSON.Coded>(_ sparse: String, _ type: Value.Type) -> String {
                do throws(JSON.Error) {
                    return try GitHub.Example.text(sparse, of: type)
                } catch {
                    return "\(error)"
                }
            }

            static func response(_ status: IETF.RFC.`9110`.Status, _ body: String) -> IETF.RFC.`9110`.Message.Response<[Byte]> {
                .init(status: status, headers: [], content: [Byte](utf8: body))
            }
        }

        static let moment: Int64 = 1_797_966_000

        static func tokens(
            _ fake: Fake,
            owners: [GitHub.API.Owner.Login]? = nil,
            directory: File.Directory? = nil,
            at now: @escaping @Sendable () -> Int64 = { moment }
        ) throws -> GitHub.App.Tokens {
            try GitHub.App.Tokens(
                identity: "42",
                key: .init(pem: pkcs1),
                agent: "tests",
                version: "2022-11-28",
                owners: owners,
                directory: directory,
                over: fake.client,
                now: now
            )
        }

        static func directory(_ name: String) throws -> File.Directory {
            let anchor = try File.Path.Temporary.deterministic(prefix: "github-app-tests", key: "", suffix: "")
            return File.Directory(try File.Path.Temporary.sibling(of: anchor, prefix: "github-app-\(name)-", suffix: ""))
        }

        static func mints(_ fake: Fake) -> Int {
            fake.asked.withLock { $0.filter { $0.hasPrefix("POST ") }.count }
        }

        @Test
        func `a later process takes the token from the directory, and the file is its user's alone`() async throws {
            let fake = Fake()
            let directory = try Self.directory("shared")
            let first = try await Self.tokens(fake, directory: directory).token(for: "quill")
            let second = try await Self.tokens(fake, directory: directory).token(for: "Quill")
            #expect(first == second)
            #expect(Self.mints(fake) == 1)
            #expect(fake.asked.withLock { $0.count } == 2)
            let file = GitHub.App.Cache(directory: directory, identity: "42").file(owner: "quill", permissions: [])
            let permissions = try File.System.Metadata.Permissions(at: file.path)
            #expect(permissions == [.owner.read, .owner.write])
        }

        @Test
        func `a kept token with less than five minutes left is not used`() async throws {
            let fake = Fake()
            let directory = try Self.directory("margin")
            _ = try await Self.tokens(fake, directory: directory).token(for: "quill")
            let expires = try #require(GitHub.App.Cache(directory: directory, identity: "42").read(owner: "quill", permissions: [], at: Self.moment)).expires
            _ = try await Self.tokens(fake, directory: directory) { expires - 301 }.token(for: "quill")
            #expect(Self.mints(fake) == 1)
            _ = try await Self.tokens(fake, directory: directory) { expires - 300 }.token(for: "quill")
            #expect(Self.mints(fake) == 2)
        }

        @Test
        func `two sets of permissions never share a token`() async throws {
            let fake = Fake()
            let directory = try Self.directory("narrowed")
            let tokens = try Self.tokens(fake, directory: directory)
            let read = GitHub.App.Permission(name: "contents", level: "read")
            let write = GitHub.App.Permission(name: "contents", level: "write")
            _ = try await tokens.token(for: "quill")
            _ = try await tokens.token(for: "quill", permissions: [read])
            _ = try await tokens.token(for: "quill", permissions: [write])
            let other = try Self.tokens(fake, directory: directory)
            _ = try await other.token(for: "quill", permissions: [read])
            _ = try await other.token(for: "quill", permissions: [read, read])
            #expect(Self.mints(fake) == 3)
            #expect(
                fake.bodies.withLock { $0 } == [
                    "{}", #"{"permissions":{"contents":"read"}}"#, #"{"permissions":{"contents":"write"}}"#,
                ]
            )
        }

        @Test
        func `a permission GitHub does not know is refused without a request, never left out of one`() async throws {
            let fake = Fake()
            let tokens = try Self.tokens(fake)
            for unknown in [GitHub.App.Permission(name: "content", level: "read"), .init(name: "contents", level: "all")] {
                await #expect(throws: GitHub.Failure.unprintable) {
                    try await tokens.token(for: "quill", permissions: [.init(name: "metadata", level: "read"), unknown])
                }
            }
            #expect(fake.asked.withLock { $0.isEmpty })
        }

        @Test
        func `an owner outside the list is refused without a request`() async throws {
            let fake = Fake()
            let tokens = try Self.tokens(fake, owners: ["Quill"])
            await #expect(throws: GitHub.Failure.refused(.init(message: "no token is minted for ada"), .forbidden)) {
                try await tokens.token(for: "ada")
            }
            await #expect(throws: GitHub.Failure.self) { try await tokens.client(for: "../quill") }
            #expect(fake.asked.withLock { $0.isEmpty })
            #expect(try await tokens.token(for: "quill").value == "ghs_quill")
        }

        @Test
        func `no token or key shows in a description`() throws {
            let token = GitHub.App.Token(value: "ghs_secret", expires: 1)
            let minted = GitHub.InstallationToken(token: "ghs_secret", expiresAt: .init(text: "2026-12-22T20:00:00Z"))
            let key = try GitHub.App.Key(pem: Self.pkcs1)
            var shown = ""
            for value in [token, minted, key, GitHub.App(identity: "42", key: key, directory: try Self.directory("shown"))] as [Any] {
                shown += String(describing: value) + String(reflecting: value)
                dump(value, to: &shown)
            }
            #expect(!shown.contains("ghs_secret"))
            #expect(!shown.contains("modulus") && !shown.contains("exponent"))
        }

        static func shown(_ error: some Swift.Error) -> String {
            var shown = String(describing: error) + String(reflecting: error)
            dump(error, to: &shown)
            return shown
        }

        static func secrets(_ fake: Fake) -> [String] {
            let assertions = fake.bearers.withLock { $0.filter { $0.contains(".") } }
            let parts = assertions.flatMap { $0.split(separator: ".").map { String($0) } }
            let key = pkcs1.split(separator: "\n").filter { !$0.hasPrefix("-----") }.map { String($0) }
            return assertions + parts + key + ["ghs_", "modulus", "exponent"]
        }

        @Test
        func `the error of a refused token call holds no token, key or assertion`() async throws {
            let fake = Fake()
            let tokens = try Self.tokens(fake)
            _ = try await tokens.token(for: "quill")
            let failure = await #expect(throws: GitHub.Failure.self) { try await tokens.token(for: "nobody") }
            let shown = Self.shown(try #require(failure))
            #expect(!Self.secrets(fake).isEmpty)
            #expect(Self.secrets(fake).allSatisfy { !shown.contains($0) })
        }

        @Test
        func `the error of a failed token call holds no token, key or assertion`() async throws {
            // SAFETY: each lock is held for one read or write by the client's answer and the test, and guards only the value it holds.
            let sent = Mutex<[String]>([])
            let client = HTTP.Client { request throws(HTTP.Client.Error) in
                sent.withLock { $0.append(String(request.headers[.authorization].first?.text.dropFirst("Bearer ".count) ?? "")) }
                throw .unreachable
            }
            let tokens = try GitHub.App.Tokens(identity: "42", key: .init(pem: Self.pkcs1), agent: "tests", version: "2022-11-28", over: client)
            let failure = await #expect(throws: GitHub.Failure.self) { try await tokens.token(for: "quill") }
            let shown = Self.shown(try #require(failure))
            let assertion = try #require(sent.withLock { $0.first })
            #expect(assertion.split(separator: ".").count == 3)
            #expect(([assertion, "ghs_", "modulus", "exponent"] + assertion.split(separator: ".").map { String($0) }).allSatisfy { !shown.contains($0) })
        }

        @Test
        func `the error of a key that cannot be read holds nothing of its text`() {
            let body = "MIIEsecretsecretsecret"
            let failure = #expect(throws: GitHub.App.Error.self) { try GitHub.App.Key(pem: Self.armoured("RSA PRIVATE KEY", body)) }
            #expect(failure.map { !Self.shown($0).contains(body) } == true)
        }

        @Test
        func `both armours of one key are the same key, and other text is refused`() throws {
            #expect(try GitHub.App.Key(pem: Self.pkcs1) == GitHub.App.Key(pem: Self.pkcs8))
            for text in ["", "not a key", Self.armoured("CERTIFICATE", "AAAA"), Self.armoured("RSA PRIVATE KEY", "AAAA")] {
                #expect(throws: GitHub.App.Error.malformedKey) { try GitHub.App.Key(pem: text) }
            }
        }

        @Test
        func `the App proves itself with an assertion that the key's public half verifies`() async throws {
            let fake = Fake()
            _ = try await Self.tokens(fake).token(for: "quill")
            let assertion = try #require(fake.bearers.withLock { $0.first })
            let parts = assertion.split(separator: ".").map { String($0) }
            try #require(parts.count == 3)
            let claims = try #require([Byte](base64URLEncoded: parts[1]))
            #expect(String(decoding: claims, as: UTF8.self) == #"{"iat":1797965940,"exp":1797966480,"iss":"42"}"#)
            guard case .value(let key) = try GitHub.App.Key(pem: Self.pkcs1) else { return }
            let signature = try #require([Byte](base64URLEncoded: parts[2]))
            #expect(IETF.RFC.`8017`.RSASSA.PKCS1(.sha256).verify(signature.map(\.bitPattern), for: Array("\(parts[0]).\(parts[1])".utf8), key: key.publicKey))
        }

        @Test
        func `an organization and a personal account each get their own token, which is held until it is about to end`() async throws {
            let fake = Fake()
            // SAFETY: the clock is moved by the test alone, between its calls.
            let clock = Mutex(Self.moment)
            let tokens = try Self.tokens(fake) { clock.withLock { $0 } }
            #expect(try await tokens.token(for: "quill").value == "ghs_quill")
            #expect(try await tokens.token(for: "ada").value == "ghs_ada")
            #expect(try await tokens.token(for: "Quill").value == "ghs_quill")
            #expect(
                fake.asked.withLock { $0 } == [
                    "GET /orgs/quill/installation", "POST /app/installations/7/access_tokens",
                    "GET /orgs/ada/installation", "GET /users/ada/installation", "POST /app/installations/8/access_tokens",
                ]
            )
            clock.withLock { $0 += 3_400 }
            fake.expiry.withLock { $0 = "2026-12-22T21:00:00Z" }
            _ = try await tokens.token(for: "quill")
            #expect(fake.asked.withLock { $0.count } == 7)
        }

        @Test
        func `tokens told no time read the system's clock`() async throws {
            let tokens = try GitHub.App.Tokens(identity: "42", key: .init(pem: Self.pkcs1), agent: "tests", version: "2022-11-28", over: Fake().client)
            #expect(try await tokens.token(for: "quill").value == "ghs_quill")
        }

        @Test
        func `an owner without the App is refused`() async throws {
            let tokens = try Self.tokens(Fake())
            await #expect(throws: GitHub.Failure.refused(.init(message: "Not Found"), .notFound)) { try await tokens.token(for: "nobody") }
            await #expect(throws: Git.Hosting.Failure.unknown) { try await Git.Hosting(tokens).repositories(of: .init(name: "nobody")) }
        }

        @Test
        func `the hosting asks each owner with its own token and answers no private repository`() async throws {
            let hosting = Git.Hosting(try Self.tokens(Fake()))
            let quill = Git.Hosting.Owner(name: "quill")
            let ada = Git.Hosting.Owner(name: "ada")
            #expect(try await hosting.repositories(of: quill) == [Git.Repository(owner: quill, name: "ink")])
            #expect(try await hosting.repositories(of: ada) == [Git.Repository(owner: ada, name: "engine")])
            #expect(try await hosting.commits(in: Git.Repository(owner: ada, name: "engine"), since: nil, limit: Cardinal(5)).map(\.message) == ["m"])
        }
    }
#endif
