import Coder_Macros
public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiOverview: Hashable, Sendable, JSON.Coded {
        public var verifiablePasswordAuthentication: Bool
        public var sshKeyFingerprints: GitHub.ApiOverview.SshKeyFingerprints?
        public var sshKeys: [Swift.String]?
        public var hooks: [Swift.String]?
        public var githubEnterpriseImporter: [Swift.String]?
        public var web: [Swift.String]?
        public var sharedIngress: [Swift.String]?
        public var api: [Swift.String]?
        public var git: [Swift.String]?
        public var packages: [Swift.String]?
        public var pages: [Swift.String]?
        public var importer: [Swift.String]?
        public var actions: [Swift.String]?
        public var actionsMacos: [Swift.String]?
        public var codespaces: [Swift.String]?
        public var dependabot: [Swift.String]?
        public var copilot: [Swift.String]?
        public var commitSigningKeys: [Swift.String]?
        public var domains: GitHub.ApiOverview.Domains?

        public init(
            verifiablePasswordAuthentication: Bool,
            sshKeyFingerprints: GitHub.ApiOverview.SshKeyFingerprints? = nil,
            sshKeys: [Swift.String]? = nil,
            hooks: [Swift.String]? = nil,
            githubEnterpriseImporter: [Swift.String]? = nil,
            web: [Swift.String]? = nil,
            sharedIngress: [Swift.String]? = nil,
            api: [Swift.String]? = nil,
            git: [Swift.String]? = nil,
            packages: [Swift.String]? = nil,
            pages: [Swift.String]? = nil,
            importer: [Swift.String]? = nil,
            actions: [Swift.String]? = nil,
            actionsMacos: [Swift.String]? = nil,
            codespaces: [Swift.String]? = nil,
            dependabot: [Swift.String]? = nil,
            copilot: [Swift.String]? = nil,
            commitSigningKeys: [Swift.String]? = nil,
            domains: GitHub.ApiOverview.Domains? = nil
        ) {
            self.verifiablePasswordAuthentication = verifiablePasswordAuthentication
            self.sshKeyFingerprints = sshKeyFingerprints
            self.sshKeys = sshKeys
            self.hooks = hooks
            self.githubEnterpriseImporter = githubEnterpriseImporter
            self.web = web
            self.sharedIngress = sharedIngress
            self.api = api
            self.git = git
            self.packages = packages
            self.pages = pages
            self.importer = importer
            self.actions = actions
            self.actionsMacos = actionsMacos
            self.codespaces = codespaces
            self.dependabot = dependabot
            self.copilot = copilot
            self.commitSigningKeys = commitSigningKeys
            self.domains = domains
        }
    }
}

extension GitHub.ApiOverview.Domains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsInbound: Hashable, Sendable, JSON.Coded {
        public var fullDomains: [Swift.String]?
        public var wildcardDomains: [Swift.String]?

        public init(fullDomains: [Swift.String]? = nil, wildcardDomains: [Swift.String]? = nil) {
            self.fullDomains = fullDomains
            self.wildcardDomains = wildcardDomains
        }
    }
}

extension GitHub.ApiOverview.Domains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtifactAttestations: Hashable, Sendable, JSON.Coded {
        public var trustDomain: Swift.String?
        public var services: [Swift.String]?

        public init(trustDomain: Swift.String? = nil, services: [Swift.String]? = nil) {
            self.trustDomain = trustDomain
            self.services = services
        }
    }
}

extension GitHub.ApiOverview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SshKeyFingerprints: Hashable, Sendable, JSON.Coded {
        @Named("SHA256_RSA")
        public var sha256Rsa: Swift.String?
        @Named("SHA256_DSA")
        public var sha256Dsa: Swift.String?
        @Named("SHA256_ECDSA")
        public var sha256Ecdsa: Swift.String?
        @Named("SHA256_ED25519")
        public var sha256Ed25519: Swift.String?

        public init(sha256Rsa: Swift.String? = nil, sha256Dsa: Swift.String? = nil, sha256Ecdsa: Swift.String? = nil, sha256Ed25519: Swift.String? = nil) {
            self.sha256Rsa = sha256Rsa
            self.sha256Dsa = sha256Dsa
            self.sha256Ecdsa = sha256Ecdsa
            self.sha256Ed25519 = sha256Ed25519
        }
    }
}

extension GitHub.ApiOverview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public var website: [Swift.String]?
        public var codespaces: [Swift.String]?
        public var copilot: [Swift.String]?
        public var packages: [Swift.String]?
        public var storage: [Swift.String]?
        public var actions: [Swift.String]?
        public var actionsInbound: GitHub.ApiOverview.Domains.ActionsInbound?
        public var artifactAttestations: GitHub.ApiOverview.Domains.ArtifactAttestations?

        public init(
            website: [Swift.String]? = nil,
            codespaces: [Swift.String]? = nil,
            copilot: [Swift.String]? = nil,
            packages: [Swift.String]? = nil,
            storage: [Swift.String]? = nil,
            actions: [Swift.String]? = nil,
            actionsInbound: GitHub.ApiOverview.Domains.ActionsInbound? = nil,
            artifactAttestations: GitHub.ApiOverview.Domains.ArtifactAttestations? = nil
        ) {
            self.website = website
            self.codespaces = codespaces
            self.copilot = copilot
            self.packages = packages
            self.storage = storage
            self.actions = actions
            self.actionsInbound = actionsInbound
            self.artifactAttestations = artifactAttestations
        }
    }
}
