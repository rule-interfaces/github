#if Identity
    import Byte
    import GitHub_API
    import GitHub_API_Identity
    import HTTP
    import HTTP_Client
    import IETF_RFC_7515
    import IETF_RFC_7517
    import IETF_RFC_7518
    import IETF_RFC_7519
    import IETF_RFC_8259
    import IETF_RFC_9110
    import Time

    extension GitHub.API.Workflow.Identity {
        struct Signed: Sendable {
            var repository: String
            var ref: String
            var workflow: String
            var caller: String
            var issuer: String
            var audience: String
            var expires: Time.Instant
            var identifier: String

            init(
                repository: String,
                ref: String = "refs/heads/main",
                workflow: String,
                caller: String? = nil,
                issuer: String = GitHub.API.Workflow.Identity.issuer,
                audience: String,
                expires: Time.Instant,
                identifier: String = Self.identifier
            ) {
                self.repository = repository
                self.ref = ref
                self.workflow = "\(repository)/.github/workflows/\(workflow)@\(ref)"
                self.caller = caller.map { "\(repository)/.github/workflows/\($0)@\(ref)" } ?? self.workflow
                self.issuer = issuer
                self.audience = audience
                self.expires = expires
                self.identifier = identifier
            }
        }
    }

    extension GitHub.API.Workflow.Identity.Signed {
        static let identifier = "invented"

        var token: String {
            get throws {
                let claims = try IETF.RFC.`7519`.JWT.Claims(
                    issuer: issuer,
                    audience: [audience],
                    expiration: expires,
                    extensions: [
                        "repository": .string(repository),
                        "ref": .string(ref),
                        "workflow_ref": .string(caller),
                        "job_workflow_ref": .string(workflow),
                    ]
                )
                let header = try IETF.RFC.`7515`.Header(algorithm: "RS256", identifier: identifier, type: "JWT")
                let key = try IETF.RFC.`7517`.Key([Byte](utf8: "{\(Self.modulus),\(Self.exponents)}"))
                let signer = try IETF.RFC.`7518`.Signer(.rs256, key: key)
                return try IETF.RFC.`7515`.JWS(header: header, payload: claims.bytes).signed(by: signer).description
            }
        }

        static let published = #"{"keys":[{"use":"sig","alg":"RS256","kid":"\#(identifier)",\#(modulus)}]}"#

        static func keys(at now: Time.Instant) -> GitHub.API.Workflow.Identity.Keys {
            .init(over: .answered { _ in .init(status: .ok, headers: [], content: [Byte](utf8: published)) }, now: { now })
        }
    }
#endif
