#if App
    import File_System
    import IETF_RFC_7515
    import JSON
    import Testing

    @testable import GitHub_API_App

    enum `GitHub.API.App Tests` {}

    extension `GitHub.API.App Tests` {
        @Suite
        struct `GitHub App Tests` {

            @Test
            func `a cached token keeps its text`() throws {
                let text = #"{"token":"ghs_1","expires":1797111717}"#
                let token = try GitHub.API.App.Token.coder.parse(text)
                #expect(token == GitHub.API.App.Token(value: "ghs_1", expires: 1_797_111_717))
                var written: [Swift.UInt8] = []
                try GitHub.API.App.Token.coder.serialize(token, into: &written)
                #expect(Swift.String(decoding: written, as: Swift.UTF8.self) == text)
                guard case .object(let members) = GitHub.API.App.Token.coder.shape else {
                    Issue.record("expected the token's shape to be an object")
                    return
                }
                #expect(members.map(\.key) == ["token", "expires"])
            }

            @Test
            func `a missing keychain item names the service and how to import a new key`() {
                do throws(GitHub.API.App.Error) {
                    _ = try GitHub.API.App.resolve(identity: "1", keyPath: nil, name: File.Path.Component(unchecked: "no-such-bot-for-tests"))
                        .key.signing()
                    Issue.record("expected the missing keychain item to be refused")
                } catch {
                    let message = error.description
                    #expect(message.contains("no-such-bot-for-tests"))
                    #if os(macOS)
                        #expect(message.contains("generate a new private key"))
                        #expect(message.contains("bin/github-app-key"))
                    #else
                        #expect(message.contains(GitHub.API.App.Variable.key))
                    #endif
                }
            }

            @Test
            func `decodes the hex security prints for a multi-line secret`() {
                #expect(GitHub.API.App.Keychain.decodedHex("2d2d0a6162") == "--\nab")
                #expect(GitHub.API.App.Keychain.decodedHex("-----BEGIN") == nil)
                #expect(GitHub.API.App.Keychain.decodedHex("abc") == nil)
            }

            @Test
            func `parses a name=level permission`() throws {
                let permission = try GitHub.API.Installation.Permission(argument: "contents=read")
                #expect(permission.name == "contents")
                #expect(permission.level == "read")
            }

            @Test(arguments: [
                "contents", "contents=", "=read", "contents=read=write", "Contents=read",
                "contents=READ", "contents-x=read", "contents=read;rm -rf /", "",
            ])
            func `rejects a malformed permission`(argument: Swift.String) {

                #expect(throws: GitHub.API.App.Error.self) {
                    try GitHub.API.Installation.Permission(argument: argument)
                }
            }

            @Test(arguments: ["swift-molecules", "swift-institute", "a", "swift-ietf"])
            func `accepts a GitHub organization login`(login: Swift.String) throws {
                try GitHub.API.App.validate(login)
            }

            @Test(arguments: ["", "-leading", "trailing-", "has space", "../escape", "a/b", "org?x"])
            func `rejects anything that is not a login`(login: Swift.String) {

                #expect(throws: GitHub.API.App.Error.self) {
                    try GitHub.API.App.validate(login)
                }
            }

            @Test
            func `keys the cache by owner and permission set, in any order`() {
                let owner = GitHub.API.Owner.Login("swift-molecules")
                let metadata = GitHub.API.Installation.Permission(name: "metadata", level: "read")
                let contents = GitHub.API.Installation.Permission(name: "contents", level: "read")
                #expect(GitHub.API.App.Cache.key(owner: owner, permissions: []) == "swift-molecules.all")
                #expect(GitHub.API.App.Cache.key(owner: owner, permissions: [contents]) == "swift-molecules.contents-read")
                #expect(
                    GitHub.API.App.Cache.key(owner: owner, permissions: [metadata, contents])
                        == GitHub.API.App.Cache.key(owner: owner, permissions: [contents, metadata])
                )
            }

            @Test
            func `holds a token back once it is inside the refresh margin`() {
                let token = GitHub.API.App.Token(value: "irrelevant", expires: 1_000)
                #expect(token.isUsable(at: 0))
                #expect(token.isUsable(at: 699))
                #expect(!token.isUsable(at: 700))
                #expect(!token.isUsable(at: 1_001))
            }

            @Test
            func `encodes the assertion's signing input as unpadded base64url`() throws {
                let unsigned = try GitHub.API.App.Assertion.unsigned(claims: #"{"iat":1,"exp":2,"iss":"7"}"#)
                let input = Swift.String(decoding: unsigned.signingInput.map(\.bitPattern), as: Swift.UTF8.self)
                let parts = input.split(separator: ".", omittingEmptySubsequences: false)
                #expect(parts.count == 2)

                #expect(!input.contains("="))
                #expect(!input.contains("+"))
                #expect(!input.contains("/"))
                #expect(parts[0] == "eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9")
            }
        }
    }

    extension `GitHub.API.App Tests` {
        @Suite
        struct `GitHub App Key Tests` {

            @Test
            func `without a cached token the key file is read, and one that is no key is refused`() throws {
                let anchor = try File.Path.Temporary.deterministic(prefix: "github-app-tests", key: "", suffix: "")
                let directory = File.Directory(try File.Path.Temporary.sibling(of: anchor, prefix: "github-app-key-", suffix: ""))
                try directory.create.recursive()
                let file = directory[file: File.Path.Component(unchecked: "key.pem")]
                let pem = "-----BEGIN RSA PRIVATE KEY-----\n" + "MAMCAQA=" + "\n-----END RSA PRIVATE KEY-----"
                try file.write.atomic(pem)

                #expect(throws: GitHub.API.App.Error.self) { try GitHub.API.App.Key.file(file).signing() }
                let missing = directory[file: File.Path.Component(unchecked: "none.pem")]
                #expect(throws: GitHub.API.App.Error.self) { try GitHub.API.App.Key.file(missing).signing() }
            }

            @Test
            func `an identity that nothing gives is asked of the keychain`() {
                #expect(throws: GitHub.API.App.Error.self) {
                    try GitHub.API.App.resolve(identity: nil, keyPath: nil, name: File.Path.Component(unchecked: "no-such-bot-for-tests"))
                }
            }
        }
    }
#endif
