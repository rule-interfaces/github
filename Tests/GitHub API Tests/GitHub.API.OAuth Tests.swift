import GitHub_API
import IETF_RFC_3986
import IETF_RFC_7636
import Testing

@Suite(.timeLimit(.minutes(1)))
struct `GitHub.API.OAuth Tests` {
    static let callback = IETF.RFC.`3986`.URI(unchecked: "https://rule.codes/callback")

    static func body(_ exchange: GitHub.API.OAuth.Exchange) throws -> String {
        let request = try GitHub.API.OAuth.API.router.request(for: .exchange(exchange))
        #expect(request.method == .post && request.target.reference == "/login/oauth/access_token")
        #expect(request.headers[.init(unchecked: "Accept")].first?.text == "application/json")
        #expect(try GitHub.API.OAuth.API.router.call(for: request) == .exchange(exchange))
        return String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    @Test
    func `a code is exchanged with what was given, and with nothing else`() throws {
        #expect(try Self.body(.init(client: "c", secret: "s", code: "x")) == #"{"client_id":"c","client_secret":"s","code":"x"}"#)
        #expect(
            try Self.body(.init(client: "c", secret: "s", code: "x", redirect: Self.callback, verifier: "v"))
                == #"{"client_id":"c","client_secret":"s","code":"x","redirect_uri":"https://rule.codes/callback","code_verifier":"v"}"#
        )
    }

    @Test
    func `the authorization address has every value escaped, and carries a PKCE challenge`() throws {
        let plain = GitHub.API.OAuth.Authorization(client: "Iv1.abc", redirect: Self.callback, scopes: ["read:user", "user:email"], state: "a b")
        #expect(
            "\(try plain.address)"
                == "https://github.com/login/oauth/authorize?client_id=Iv1.abc&redirect_uri=https%3A%2F%2Frule.codes%2Fcallback"
                + "&scope=read%3Auser%20user%3Aemail&state=a%20b"
        )
        let challenge = try IETF.RFC.`7636`.Code.Challenge("E9Melhoa2OwvFrEMTJguCHaoeK1t8URWbuGJSstw-cM", method: .s256)
        let challenged = GitHub.API.OAuth.Authorization(client: "Iv1.abc", redirect: Self.callback, scopes: ["user:email"], state: "s", challenge: challenge)
        #expect("\(try challenged.address)".hasSuffix("&state=s&code_challenge=E9Melhoa2OwvFrEMTJguCHaoeK1t8URWbuGJSstw-cM&code_challenge_method=S256"))
    }

    @Test
    func `a token is read with its scopes, which GitHub may leave out, and an empty one is not`() async throws {
        func exchange(_ body: String) async throws -> GitHub.API.OAuth.Token {
            try await GitHub.API.OAuth.API(sending: { _ in Wire.response(.ok, body) }).exchange(.init(client: "c", secret: "s", code: "x"))
        }
        #expect(try await exchange(#"{"access_token":"gho_1","token_type":"bearer","scope":"repo"}"#) == .init(value: "gho_1", type: "bearer", scope: "repo"))
        #expect(try await exchange(#"{"access_token":"gho_1","token_type":"bearer"}"#).scope.isEmpty)
        await #expect(throws: GitHub.Failure.unreadable) { try await exchange(#"{"access_token":"","token_type":"bearer"}"#) }
    }

    @Test
    func `an error that GitHub answers with 200 is a denial`() async {
        for uri in [nil, "https://docs.github.com"] {
            let said = uri.map { #","error_uri":"\#($0)""# } ?? ""
            let github = GitHub.API.OAuth.API(sending: { _ in
                Wire.response(.ok, #"{"error":"bad_verification_code","error_description":"The code passed is incorrect or expired."\#(said)}"#)
            })
            let denial = GitHub.Failure.Denial(
                error: "bad_verification_code",
                detail: "The code passed is incorrect or expired.",
                uri: uri.map { .init(unchecked: $0) }
            )
            await #expect(throws: GitHub.Failure.forbidden(denial)) { try await github.exchange(.init(client: "c", secret: "s", code: "x")) }
        }
    }
}
