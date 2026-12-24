#if Identity
    import Byte
    import Git
    import GitHub_API
    import GitHub_API_Identity
    import HTTP
    import HTTP_Client
    import IETF_RFC_7517
    import IETF_RFC_7519
    import IETF_RFC_9110
    import Testing
    import Time

    @Suite struct `GitHub.API.Workflow.Identity Tests` {
        typealias Identity = GitHub.API.Workflow.Identity

        static let now = Time.Instant(secondsSinceUnixEpoch: 1_800_000_000)
        static let audience = "https://example.com"

        static func signed(
            workflow: String = "sweep.yml",
            caller: String? = nil,
            issuer: String = Identity.issuer,
            audience: String = Self.audience,
            expires: Int64 = 300,
            identifier: String = Identity.Signed.identifier
        ) throws -> String {
            try Identity.Signed(
                repository: "octo-org/octo-repo",
                workflow: workflow,
                caller: caller,
                issuer: issuer,
                audience: audience,
                expires: .init(secondsSinceUnixEpoch: now.seconds + expires),
                identifier: identifier
            ).token
        }

        static func identity(of token: String) async throws(Identity.Failure) -> Identity {
            try await Identity.Signed.keys(at: now).identity(of: token, audience: audience)
        }

        @Test func `a signed token gives its repository, its ref and the file that holds its job`() async throws {
            let identity = try await Self.identity(of: Self.signed(caller: "sweep-linux.yml"))
            #expect(identity.repository == GitHub.API.Repository.Slug("octo-org/octo-repo"))
            #expect(identity.ref.description == "refs/heads/main")
            #expect(identity.workflow.path.description == ".github/workflows/sweep.yml")
            #expect(identity.workflow.repository == identity.repository)
            #expect(identity.expires.seconds == Self.now.seconds + 300)
        }

        @Test func `a token whose signature or claims were changed is forged`() async throws {
            let parts = try Self.signed().split(separator: ".").map(String.init)
            let other = try Self.signed(workflow: "other.yml").split(separator: ".").map(String.init)
            await #expect(throws: Identity.Failure.forged) { try await Self.identity(of: [parts[0], other[1], parts[2]].joined(separator: ".")) }
            await #expect(throws: Identity.Failure.forged) { try await Self.identity(of: [parts[0], parts[1], other[2]].joined(separator: ".")) }
        }

        @Test func `a token that is not signed, or names a key GitHub does not publish, is refused`() async throws {
            await #expect(throws: Identity.Failure.unreadable) { try await Self.identity(of: "") }
            await #expect(throws: Identity.Failure.unreadable) { try await Self.identity(of: "sha256=00") }
            await #expect(throws: Identity.Failure.unknown) { try await Self.identity(of: Self.signed(identifier: "other")) }
        }

        @Test func `another issuer, another audience and an expired token are refused`() async throws {
            await #expect(throws: Identity.Failure.claims(.issuer(Identity.issuer))) {
                try await Self.identity(of: Self.signed(issuer: "https://example.org"))
            }
            await #expect(throws: Identity.Failure.claims(.audience(Self.audience))) {
                try await Self.identity(of: Self.signed(audience: "https://example.org"))
            }
            await #expect(throws: Identity.Failure.claims(.expired)) { try await Self.identity(of: Self.signed(expires: -61)) }
        }

        @Test func `a workflow reference reads back what it writes, and refuses what is none`() {
            let text = "octo-org/octo-repo/.github/workflows/sweep.yml@refs/heads/main"
            #expect(GitHub.API.Workflow.Reference(text)?.description == text)
            for wrong in ["", "sweep.yml", "a/b/.github/workflows/a.yml", "a/b/@refs/heads/main", "a/b/.github/workflows/a.yml@"] {
                #expect(GitHub.API.Workflow.Reference(wrong) == nil, "\(wrong)")
            }
        }
    }
#endif
