#if App
    import File_System
    import JSON
    import Testing

    @testable import GitHub_API_App

    enum `GitHub.App Tests` {}

    extension `GitHub.App Tests` {
        @Suite
        struct `GitHub App Tests` {

            @Test
            func `a cached token keeps its text`() throws {
                let text = #"{"token":"ghs_1","expires":1797111717}"#
                let token = try GitHub.App.Token.coder.parse(text)
                #expect(token == GitHub.App.Token(value: "ghs_1", expires: 1_797_111_717))
                var written: [Swift.UInt8] = []
                try GitHub.App.Token.coder.serialize(token, into: &written)
                #expect(Swift.String(decoding: written, as: Swift.UTF8.self) == text)
                guard case .object(let members) = GitHub.App.Token.coder.shape else {
                    Issue.record("expected the token's shape to be an object")
                    return
                }
                #expect(members.map(\.key) == ["token", "expires"])
            }

            @Test
            func `a missing keychain item names the service and how to import a new key`() {
                do throws(GitHub.App.Error) {
                    _ = try GitHub.App.resolve(identity: "1", keyPath: nil, name: File.Path.Component(unchecked: "no-such-bot-for-tests"))
                        .key.signing()
                    Issue.record("expected the missing keychain item to be refused")
                } catch {
                    let message = error.description
                    #expect(message.contains("no-such-bot-for-tests"))
                    #if os(macOS)
                        #expect(message.contains("generate a new private key"))
                        #expect(message.contains("bin/github-app-key"))
                    #else
                        #expect(message.contains(GitHub.App.Variable.key))
                    #endif
                }
            }

            @Test
            func `decodes the hex security prints for a multi-line secret`() {
                #expect(GitHub.App.Keychain.decodedHex("2d2d0a6162") == "--\nab")
                #expect(GitHub.App.Keychain.decodedHex("-----BEGIN") == nil)
                #expect(GitHub.App.Keychain.decodedHex("abc") == nil)
            }

            @Test
            func `parses a name=level permission`() throws {
                let permission = try GitHub.App.Permission(argument: "contents=read")
                #expect(permission.name == "contents")
                #expect(permission.level == "read")
                #expect(permission.field == "permissions[contents]=read")
            }

            @Test(arguments: [
                "contents", "contents=", "=read", "contents=read=write", "Contents=read",
                "contents=READ", "contents-x=read", "contents=read;rm -rf /", "",
            ])
            func `rejects a malformed permission`(argument: Swift.String) {

                #expect(throws: GitHub.App.Error.self) {
                    try GitHub.App.Permission(argument: argument)
                }
            }

            @Test(arguments: ["swift-molecules", "swift-institute", "a", "swift-ietf"])
            func `accepts a GitHub organization login`(login: Swift.String) throws {
                try GitHub.App.validate(login)
            }

            @Test(arguments: ["", "-leading", "trailing-", "has space", "../escape", "a/b", "org?x"])
            func `rejects anything that is not a login`(login: Swift.String) {

                #expect(throws: GitHub.App.Error.self) {
                    try GitHub.App.validate(login)
                }
            }

            @Test
            func `keys the cache by organization and permission set`() {
                let narrow = GitHub.App.Cache.key(
                    organization: "swift-molecules",
                    permissions: [.init(name: "contents", level: "read")]
                )
                let wide = GitHub.App.Cache.key(
                    organization: "swift-molecules",
                    permissions: []
                )

                #expect(narrow != wide)
                #expect(wide == "swift-molecules.all")
                #expect(narrow == "swift-molecules.contents-read")
            }

            @Test
            func `orders the permission set so the key is stable`() {
                let one = GitHub.App.Cache.key(
                    organization: "swift-molecules",
                    permissions: [
                        .init(name: "metadata", level: "read"),
                        .init(name: "contents", level: "read"),
                    ]
                )
                let other = GitHub.App.Cache.key(
                    organization: "swift-molecules",
                    permissions: [
                        .init(name: "contents", level: "read"),
                        .init(name: "metadata", level: "read"),
                    ]
                )

                #expect(one == other)
            }

            @Test
            func `reads GitHub's expiry as POSIX seconds`() throws {
                #expect(GitHub.App.Timestamp.seconds(from: "1970-01-01T00:00:00Z") == 0)
                #expect(GitHub.App.Timestamp.seconds(from: "2026-08-01T12:00:00Z") == 1_785_585_600)
                #expect(GitHub.App.Timestamp.seconds(from: "2024-02-29T00:00:00Z") == 1_709_164_800)
            }

            @Test(arguments: [
                "2026-08-01T12:00:00+01:00", "2026-08-01 12:00:00Z", "2026-08-01T12:00:00",
                "2026-13-01T00:00:00Z", "2026-08-01T24:00:00Z", "", "Z",
            ])
            func `refuses a timestamp it cannot read exactly`(value: Swift.String) {

                #expect(GitHub.App.Timestamp.seconds(from: value) == nil)
            }

            @Test
            func `holds a token back once it is inside the refresh margin`() {
                let token = GitHub.App.Token(value: "irrelevant", expires: 1_000)
                #expect(token.isUsable(at: 0))
                #expect(token.isUsable(at: 699))
                #expect(!token.isUsable(at: 700))
                #expect(!token.isUsable(at: 1_001))
            }

            @Test
            func `encodes the assertion's signing input as unpadded base64url`() {
                let input = GitHub.App.Assertion.signingInput(
                    header: #"{"alg":"RS256","typ":"JWT"}"#,
                    claims: #"{"iat":1,"exp":2,"iss":"7"}"#
                )
                let parts = input.split(separator: ".", omittingEmptySubsequences: false)
                #expect(parts.count == 2)

                #expect(!input.contains("="))
                #expect(!input.contains("+"))
                #expect(!input.contains("/"))
                #expect(parts[0] == "eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9")
            }
        }
    }

    extension `GitHub.App Tests` {
        @Suite
        struct `GitHub App Token Tests` {

            static func directory(_ name: Swift.String) throws -> File.Directory {
                let anchor = try File.Path.Temporary.deterministic(prefix: "github-app-tests", key: "", suffix: "")
                let path = try File.Path.Temporary.sibling(of: anchor, prefix: "github-app-\(name)-", suffix: "")
                return File.Directory(path)
            }

            static func app(
                command: [Swift.String] = ["false"],
                key: GitHub.App.Key = .keychain(service: "no-such-bot-for-tests")
            )
                throws -> GitHub.App
            {
                GitHub.App(identity: "1", key: key, directory: try directory("cache"), command: command)
            }

            static func shell(_ script: Swift.String) -> [Swift.String] { ["sh", "-c", script, "gh"] }

            @Test
            func `a cached token is used until it is about to expire`() throws {
                let app = try Self.app()
                let token = GitHub.App.Token(value: "ghs_1", expires: .max)
                try GitHub.App.Cache(directory: app.directory).write(token, organization: "rule-codes", permissions: [])

                let (read, cached) = try app.token(organization: "rule-codes", permissions: [])
                #expect(read == token)
                #expect(cached)
            }

            @Test
            func `without a cached token the key file is read, and one that is no key is refused`() throws {
                let directory = try Self.directory("key")
                try directory.create.recursive()
                let file = directory[file: File.Path.Component(unchecked: "key.pem")]
                let pem = "-----BEGIN RSA PRIVATE KEY-----\n" + "MAMCAQA=" + "\n-----END RSA PRIVATE KEY-----"
                try file.write.atomic(pem)

                #expect(throws: GitHub.App.Error.self) {
                    try Self.app(key: .file(file)).token(organization: "rule-codes", permissions: [])
                }
                let missing = directory[file: File.Path.Component(unchecked: "none.pem")]
                #expect(throws: GitHub.App.Error.self) { try GitHub.App.Key.file(missing).signing() }
            }

            @Test
            func `an identity that nothing gives is asked of the keychain`() {
                #expect(throws: GitHub.App.Error.self) {
                    try GitHub.App.resolve(identity: nil, keyPath: nil, name: File.Path.Component(unchecked: "no-such-bot-for-tests"))
                }
            }

            @Test
            func `the installation and its token are read from gh's answers`() throws {
                let app = try Self.app(
                    command: Self.shell(
                        #"case "$*" in *"/orgs/rule-codes/installation"*) printf '{"id":7}';; "#
                            + #"*"permissions[contents]=read /app/installations/7/access_tokens") "#
                            + #"printf '{"token":"ghs_1","expires_at":"1970-01-01T00:00:01Z"}';; *) exit 1;; esac"#
                    )
                )
                let assertion = GitHub.App.Assertion(compact: "a.b.c")

                #expect(try app.installation(organization: "rule-codes", assertion: assertion) == "7")
                let token = try app.mint(installation: "7", permissions: [.init(name: "contents", level: "read")], assertion: assertion)
                #expect(token == GitHub.App.Token(value: "ghs_1", expires: 1))
            }

            @Test(arguments: [
                ("echo '  refused  '; exit 1", "exited 1: refused"),
                ("echo ' denied ' >&2; exit 2", "exited 2: denied"),
                ("exit 0", "captured no output"),
                ("echo nothing", "unparseable"),
                ("echo '{}'", "not installed"),
                ("kill -9 $$", "did not exit normally"),
            ])
            func `an answer of gh that cannot be used says why`(script: Swift.String, reason: Swift.String) throws {
                let app = try Self.app(command: Self.shell(script))
                do throws(GitHub.App.Error) {
                    _ = try app.installation(organization: "rule-codes", assertion: .init(compact: "a.b.c"))
                    Issue.record("expected the answer to be refused")
                } catch {
                    #expect(error.description.contains(reason), "\(error)")
                }
            }

            @Test
            func `surrounding blank space is trimmed`() {
                #expect(" \n\r\tx y\t\r\n ".trimmed() == "x y")
            }
        }
    }
#endif
