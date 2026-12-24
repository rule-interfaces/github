#if Identity
    import Git
    public import GitHub_API
    public import IETF_RFC_7517
    import IETF_RFC_7518
    public import IETF_RFC_7519
    import IETF_RFC_8259
    public import Time

    extension GitHub.API.Workflow.Identity {
        static let leeway = Swift.Duration.seconds(60)

        public init(
            checking token: IETF.RFC.`7519`.JWT,
            against keys: IETF.RFC.`7517`.Key.Set,
            audience: String,
            at now: Time.Instant
        ) throws(Failure) {
            guard let identifier = token.header.identifier, let key = keys.key(identifier: identifier) else { throw .unknown }
            let verifier: IETF.RFC.`7518`.Verifier
            do throws(IETF.RFC.`7518`.Error) {
                verifier = try IETF.RFC.`7518`.Verifier(.rs256, key: key)
            } catch {
                throw .unknown
            }
            guard token.jws.isValid(by: verifier) else { throw .forged }
            let claims: IETF.RFC.`7519`.JWT.Claims
            do throws(IETF.RFC.`7519`.JWT.Claims.Error) {
                claims = try IETF.RFC.`7519`.JWT.Claims(token.payload)
                try claims.check(issuer: Self.issuer)
                try claims.check(audience: audience)
                try claims.check(at: now, leeway: Self.leeway)
            } catch {
                throw .claims(error)
            }
            try self.init(claims)
        }

        init(_ claims: IETF.RFC.`7519`.JWT.Claims) throws(Failure) {
            func text(_ name: String) -> String? { claims.extensions[name]?.string }
            guard let expires = claims.expiration,
                let repository = text("repository").flatMap({ GitHub.API.Repository.Slug($0) }),
                let ref = text("ref").flatMap({ Git.Ref.Name(rawValue: $0) }),
                let workflow = (text("job_workflow_ref") ?? text("workflow_ref")).flatMap({ GitHub.API.Workflow.Reference($0) })
            else { throw .unreadable }
            self.init(repository: repository, ref: ref, workflow: workflow, expires: expires)
        }
    }
#endif
