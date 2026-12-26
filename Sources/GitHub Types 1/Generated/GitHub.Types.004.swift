public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppPermissions: Hashable, Sendable, JSON.Coded {
        public var actions: GitHub.AppPermissions.Actions?
        public var administration: GitHub.AppPermissions.Administration?
        public var artifactMetadata: GitHub.AppPermissions.ArtifactMetadata?
        public var attestations: GitHub.AppPermissions.Attestations?
        public var checks: GitHub.AppPermissions.Checks?
        public var codeQuality: GitHub.AppPermissions.CodeQuality?
        public var codespaces: GitHub.AppPermissions.Codespaces?
        public var contents: GitHub.AppPermissions.Contents?
        public var dependabotSecrets: GitHub.AppPermissions.DependabotSecrets?
        public var deployments: GitHub.AppPermissions.Deployments?
        public var discussions: GitHub.AppPermissions.Discussions?
        public var environments: GitHub.AppPermissions.Environments?
        public var issues: GitHub.AppPermissions.Issues?
        public var mergeQueues: GitHub.AppPermissions.MergeQueues?
        public var metadata: GitHub.AppPermissions.Metadata?
        public var packages: GitHub.AppPermissions.Packages?
        public var pages: GitHub.AppPermissions.Pages?
        public var pullRequests: GitHub.AppPermissions.PullRequests?
        public var repositoryCustomProperties: GitHub.AppPermissions.RepositoryCustomProperties?
        public var repositoryHooks: GitHub.AppPermissions.RepositoryHooks?
        public var repositoryProjects: GitHub.AppPermissions.RepositoryProjects?
        public var secretScanningAlerts: GitHub.AppPermissions.SecretScanningAlerts?
        public var secrets: GitHub.AppPermissions.Secrets?
        public var securityEvents: GitHub.AppPermissions.SecurityEvents?
        public var singleFile: GitHub.AppPermissions.SingleFile?
        public var statuses: GitHub.AppPermissions.Statuses?
        public var vulnerabilityAlerts: GitHub.AppPermissions.VulnerabilityAlerts?
        public var workflows: Swift.String?
        public var customPropertiesForOrganizations: GitHub.AppPermissions.CustomPropertiesForOrganizations?
        public var members: GitHub.AppPermissions.Members?
        public var organizationAdministration: GitHub.AppPermissions.OrganizationAdministration?
        public var organizationCustomRoles: GitHub.AppPermissions.OrganizationCustomRoles?
        public var organizationCustomOrgRoles: GitHub.AppPermissions.OrganizationCustomOrgRoles?
        public var organizationCustomProperties: GitHub.AppPermissions.OrganizationCustomProperties?
        public var organizationCopilotSeatManagement: GitHub.AppPermissions.OrganizationCopilotSeatManagement?
        public var organizationCopilotAgentSettings: GitHub.AppPermissions.OrganizationCopilotAgentSettings?
        public var organizationCopilotRequests: Swift.String?
        public var organizationExternalPropertiesForRepos: GitHub.AppPermissions.OrganizationExternalPropertiesForRepos?
        public var organizationAnnouncementBanners: GitHub.AppPermissions.OrganizationAnnouncementBanners?
        public var organizationEvents: Swift.String?
        public var organizationHooks: GitHub.AppPermissions.OrganizationHooks?
        public var organizationPersonalAccessTokens: GitHub.AppPermissions.OrganizationPersonalAccessTokens?
        public var organizationPersonalAccessTokenRequests: GitHub.AppPermissions.OrganizationPersonalAccessTokenRequests?
        public var organizationPlan: Swift.String?
        public var organizationProjects: GitHub.AppPermissions.OrganizationProjects?
        public var organizationPackages: GitHub.AppPermissions.OrganizationPackages?
        public var organizationSecrets: GitHub.AppPermissions.OrganizationSecrets?
        public var organizationSelfHostedRunners: GitHub.AppPermissions.OrganizationSelfHostedRunners?
        public var organizationUserBlocking: GitHub.AppPermissions.OrganizationUserBlocking?
        public var emailAddresses: GitHub.AppPermissions.EmailAddresses?
        public var followers: GitHub.AppPermissions.Followers?
        public var gitSshKeys: GitHub.AppPermissions.GitSshKeys?
        public var gpgKeys: GitHub.AppPermissions.GpgKeys?
        public var interactionLimits: GitHub.AppPermissions.InteractionLimits?
        public var profile: Swift.String?
        public var starring: GitHub.AppPermissions.Starring?
        public var enterpriseCustomPropertiesForOrganizations: GitHub.AppPermissions.EnterpriseCustomPropertiesForOrganizations?

        public init(
            actions: GitHub.AppPermissions.Actions? = nil,
            administration: GitHub.AppPermissions.Administration? = nil,
            artifactMetadata: GitHub.AppPermissions.ArtifactMetadata? = nil,
            attestations: GitHub.AppPermissions.Attestations? = nil,
            checks: GitHub.AppPermissions.Checks? = nil,
            codeQuality: GitHub.AppPermissions.CodeQuality? = nil,
            codespaces: GitHub.AppPermissions.Codespaces? = nil,
            contents: GitHub.AppPermissions.Contents? = nil,
            dependabotSecrets: GitHub.AppPermissions.DependabotSecrets? = nil,
            deployments: GitHub.AppPermissions.Deployments? = nil,
            discussions: GitHub.AppPermissions.Discussions? = nil,
            environments: GitHub.AppPermissions.Environments? = nil,
            issues: GitHub.AppPermissions.Issues? = nil,
            mergeQueues: GitHub.AppPermissions.MergeQueues? = nil,
            metadata: GitHub.AppPermissions.Metadata? = nil,
            packages: GitHub.AppPermissions.Packages? = nil,
            pages: GitHub.AppPermissions.Pages? = nil,
            pullRequests: GitHub.AppPermissions.PullRequests? = nil,
            repositoryCustomProperties: GitHub.AppPermissions.RepositoryCustomProperties? = nil,
            repositoryHooks: GitHub.AppPermissions.RepositoryHooks? = nil,
            repositoryProjects: GitHub.AppPermissions.RepositoryProjects? = nil,
            secretScanningAlerts: GitHub.AppPermissions.SecretScanningAlerts? = nil,
            secrets: GitHub.AppPermissions.Secrets? = nil,
            securityEvents: GitHub.AppPermissions.SecurityEvents? = nil,
            singleFile: GitHub.AppPermissions.SingleFile? = nil,
            statuses: GitHub.AppPermissions.Statuses? = nil,
            vulnerabilityAlerts: GitHub.AppPermissions.VulnerabilityAlerts? = nil,
            workflows: Swift.String? = nil,
            customPropertiesForOrganizations: GitHub.AppPermissions.CustomPropertiesForOrganizations? = nil,
            members: GitHub.AppPermissions.Members? = nil,
            organizationAdministration: GitHub.AppPermissions.OrganizationAdministration? = nil,
            organizationCustomRoles: GitHub.AppPermissions.OrganizationCustomRoles? = nil,
            organizationCustomOrgRoles: GitHub.AppPermissions.OrganizationCustomOrgRoles? = nil,
            organizationCustomProperties: GitHub.AppPermissions.OrganizationCustomProperties? = nil,
            organizationCopilotSeatManagement: GitHub.AppPermissions.OrganizationCopilotSeatManagement? = nil,
            organizationCopilotAgentSettings: GitHub.AppPermissions.OrganizationCopilotAgentSettings? = nil,
            organizationCopilotRequests: Swift.String? = nil,
            organizationExternalPropertiesForRepos: GitHub.AppPermissions.OrganizationExternalPropertiesForRepos? = nil,
            organizationAnnouncementBanners: GitHub.AppPermissions.OrganizationAnnouncementBanners? = nil,
            organizationEvents: Swift.String? = nil,
            organizationHooks: GitHub.AppPermissions.OrganizationHooks? = nil,
            organizationPersonalAccessTokens: GitHub.AppPermissions.OrganizationPersonalAccessTokens? = nil,
            organizationPersonalAccessTokenRequests: GitHub.AppPermissions.OrganizationPersonalAccessTokenRequests? = nil,
            organizationPlan: Swift.String? = nil,
            organizationProjects: GitHub.AppPermissions.OrganizationProjects? = nil,
            organizationPackages: GitHub.AppPermissions.OrganizationPackages? = nil,
            organizationSecrets: GitHub.AppPermissions.OrganizationSecrets? = nil,
            organizationSelfHostedRunners: GitHub.AppPermissions.OrganizationSelfHostedRunners? = nil,
            organizationUserBlocking: GitHub.AppPermissions.OrganizationUserBlocking? = nil,
            emailAddresses: GitHub.AppPermissions.EmailAddresses? = nil,
            followers: GitHub.AppPermissions.Followers? = nil,
            gitSshKeys: GitHub.AppPermissions.GitSshKeys? = nil,
            gpgKeys: GitHub.AppPermissions.GpgKeys? = nil,
            interactionLimits: GitHub.AppPermissions.InteractionLimits? = nil,
            profile: Swift.String? = nil,
            starring: GitHub.AppPermissions.Starring? = nil,
            enterpriseCustomPropertiesForOrganizations: GitHub.AppPermissions.EnterpriseCustomPropertiesForOrganizations? = nil
        ) {
            self.actions = actions
            self.administration = administration
            self.artifactMetadata = artifactMetadata
            self.attestations = attestations
            self.checks = checks
            self.codeQuality = codeQuality
            self.codespaces = codespaces
            self.contents = contents
            self.dependabotSecrets = dependabotSecrets
            self.deployments = deployments
            self.discussions = discussions
            self.environments = environments
            self.issues = issues
            self.mergeQueues = mergeQueues
            self.metadata = metadata
            self.packages = packages
            self.pages = pages
            self.pullRequests = pullRequests
            self.repositoryCustomProperties = repositoryCustomProperties
            self.repositoryHooks = repositoryHooks
            self.repositoryProjects = repositoryProjects
            self.secretScanningAlerts = secretScanningAlerts
            self.secrets = secrets
            self.securityEvents = securityEvents
            self.singleFile = singleFile
            self.statuses = statuses
            self.vulnerabilityAlerts = vulnerabilityAlerts
            self.workflows = workflows
            self.customPropertiesForOrganizations = customPropertiesForOrganizations
            self.members = members
            self.organizationAdministration = organizationAdministration
            self.organizationCustomRoles = organizationCustomRoles
            self.organizationCustomOrgRoles = organizationCustomOrgRoles
            self.organizationCustomProperties = organizationCustomProperties
            self.organizationCopilotSeatManagement = organizationCopilotSeatManagement
            self.organizationCopilotAgentSettings = organizationCopilotAgentSettings
            self.organizationCopilotRequests = organizationCopilotRequests
            self.organizationExternalPropertiesForRepos = organizationExternalPropertiesForRepos
            self.organizationAnnouncementBanners = organizationAnnouncementBanners
            self.organizationEvents = organizationEvents
            self.organizationHooks = organizationHooks
            self.organizationPersonalAccessTokens = organizationPersonalAccessTokens
            self.organizationPersonalAccessTokenRequests = organizationPersonalAccessTokenRequests
            self.organizationPlan = organizationPlan
            self.organizationProjects = organizationProjects
            self.organizationPackages = organizationPackages
            self.organizationSecrets = organizationSecrets
            self.organizationSelfHostedRunners = organizationSelfHostedRunners
            self.organizationUserBlocking = organizationUserBlocking
            self.emailAddresses = emailAddresses
            self.followers = followers
            self.gitSshKeys = gitSshKeys
            self.gpgKeys = gpgKeys
            self.interactionLimits = interactionLimits
            self.profile = profile
            self.starring = starring
            self.enterpriseCustomPropertiesForOrganizations = enterpriseCustomPropertiesForOrganizations
        }
    }
}

extension GitHub.AppPermissions.Actions {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.Administration {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.ArtifactMetadata {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.Attestations {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.Checks {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.CodeQuality {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.Codespaces {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.Contents {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.DependabotSecrets {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.Deployments {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.Discussions {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.Environments {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.Issues {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.MergeQueues {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.Metadata {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.Packages {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.Pages {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.PullRequests {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.RepositoryCustomProperties {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.RepositoryHooks {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.RepositoryProjects {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            case "admin": .admin
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .admin: "admin"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.SecretScanningAlerts {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.Secrets {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.SecurityEvents {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.SingleFile {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.Statuses {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.VulnerabilityAlerts {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.CustomPropertiesForOrganizations {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.Members {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.OrganizationAdministration {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.OrganizationCustomRoles {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.OrganizationCustomOrgRoles {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.OrganizationCustomProperties {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            case "admin": .admin
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .admin: "admin"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.OrganizationCopilotSeatManagement {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.OrganizationCopilotAgentSettings {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.OrganizationExternalPropertiesForRepos {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            case "admin": .admin
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .admin: "admin"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.OrganizationAnnouncementBanners {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.OrganizationHooks {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.OrganizationPersonalAccessTokens {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.OrganizationPersonalAccessTokenRequests {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.OrganizationProjects {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            case "admin": .admin
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .admin: "admin"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.OrganizationPackages {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.OrganizationSecrets {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.OrganizationSelfHostedRunners {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.OrganizationUserBlocking {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.EmailAddresses {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.Followers {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.GitSshKeys {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.GpgKeys {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.InteractionLimits {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.Starring {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions.EnterpriseCustomPropertiesForOrganizations {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            case "admin": .admin
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .admin: "admin"
        case .other(let value): value
        }
    }
}

extension GitHub.AppPermissions {
    public enum Actions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum Administration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum ArtifactMetadata: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum Attestations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum Checks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum CodeQuality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum Codespaces: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum Contents: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum DependabotSecrets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum Deployments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum Discussions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum Issues: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum MergeQueues: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum Metadata: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum Packages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum Pages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum PullRequests: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum RepositoryCustomProperties: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum RepositoryHooks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum RepositoryProjects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case admin
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum SecretScanningAlerts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum Secrets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum SecurityEvents: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum SingleFile: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum Statuses: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum VulnerabilityAlerts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum CustomPropertiesForOrganizations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum Members: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum OrganizationAdministration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum OrganizationCustomRoles: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum OrganizationCustomOrgRoles: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum OrganizationCustomProperties: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case admin
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum OrganizationCopilotSeatManagement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum OrganizationCopilotAgentSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum OrganizationExternalPropertiesForRepos: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case admin
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum OrganizationAnnouncementBanners: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum OrganizationHooks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum OrganizationPersonalAccessTokens: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum OrganizationPersonalAccessTokenRequests: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum OrganizationProjects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case admin
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum OrganizationPackages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum OrganizationSecrets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum OrganizationSelfHostedRunners: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum OrganizationUserBlocking: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum EmailAddresses: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum Followers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum GitSshKeys: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum GpgKeys: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum InteractionLimits: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum Starring: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHub.AppPermissions {
    public enum EnterpriseCustomPropertiesForOrganizations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case admin
        case other(Swift.String)
    }
}
