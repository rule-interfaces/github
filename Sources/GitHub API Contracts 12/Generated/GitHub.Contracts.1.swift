public import GitHub
public import GitHub_API_Contracts_1
public import GitHub_API_Contracts_2
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts12 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orgs: Orgs.Interface, Sendable {
        public protocol Interface {
            var actions: GitHubContracts1.Orgs.Actions { get }
            var agents: GitHubContracts1.Orgs.Agents { get }
            var artifacts: GitHubContracts1.Orgs.Artifacts { get }
            var attestations: GitHubContracts1.Orgs.Attestations { get }
            var blocks: GitHubContracts1.Orgs.Blocks { get }
            var campaigns: GitHubContracts1.Orgs.Campaigns { get }
            var codeScanning: GitHubContracts1.Orgs.CodeScanning { get }
            var codeSecurity: GitHubContracts2.Orgs.CodeSecurity { get }
            var codespaces: GitHubContracts2.Orgs.Codespaces { get }
            var copilotSpaces: GitHubContracts2.Orgs.CopilotSpaces { get }
            var copilot: GitHubContracts2.Orgs.Copilot { get }
            var dependabot: GitHubContracts2.Orgs.Dependabot { get }
            var docker: GitHubContracts2.Orgs.Docker { get }
            var events: GitHubContracts2.Orgs.Events { get }
            var failedInvitations: GitHubContracts2.Orgs.FailedInvitations { get }
            var hooks: GitHubContracts2.Orgs.Hooks { get }
            var insights: GitHubContracts2.Orgs.Insights { get }
            var installation: GitHubContracts2.Orgs.Installation { get }
            var installations: GitHubContracts2.Orgs.Installations { get }
            var interactionLimits: GitHubContracts2.Orgs.InteractionLimits { get }
            var invitations: GitHubContracts2.Orgs.Invitations { get }
            var issueFields: GitHubContracts2.Orgs.IssueFields { get }
            var issueTypes: GitHubContracts2.Orgs.IssueTypes { get }
            var issues: GitHubContracts2.Orgs.Issues { get }
            var members: GitHubContracts2.Orgs.Members { get }
            var memberships: GitHubContracts2.Orgs.Memberships { get }
            var migrations: GitHubContracts2.Orgs.Migrations { get }
            var organizationRoles: GitHubContracts3.Orgs.OrganizationRoles { get }
            var outsideCollaborators: GitHubContracts3.Orgs.OutsideCollaborators { get }
            var packages: GitHubContracts3.Orgs.Packages { get }
            var personalAccessTokenRequests: GitHubContracts3.Orgs.PersonalAccessTokenRequests { get }
            var personalAccessTokens: GitHubContracts3.Orgs.PersonalAccessTokens { get }
            var privateRegistries: GitHubContracts3.Orgs.PrivateRegistries { get }
            var projectsV2: GitHubContracts3.Orgs.ProjectsV2 { get }
            var properties: GitHubContracts3.Orgs.Properties { get }
            var publicMembers: GitHubContracts3.Orgs.PublicMembers { get }
            var repos: GitHubContracts3.Orgs.Repos { get }
            var rulesets: GitHubContracts3.Orgs.Rulesets { get }
            var secretScanning: GitHubContracts3.Orgs.SecretScanning { get }
            var securityAdvisories: GitHubContracts3.Orgs.SecurityAdvisories { get }
            var securityManagers: GitHubContracts3.Orgs.SecurityManagers { get }
            var settings: GitHubContracts3.Orgs.Settings { get }
            var teams: GitHubContracts3.Orgs.Teams { get }
            func get(org: Swift.String) async throws(GitHub.Failure) -> GitHub.OrganizationFull
            func update(org: Swift.String, _ request: GitHubContracts12.Orgs.Request.UpdateOrgRequest) async throws(GitHub.Failure) -> GitHub.OrganizationFull
            func delete(org: Swift.String) async throws(GitHub.Failure) -> JSON
            func update(org: Swift.String, securityProduct: Swift.String, enablement: Swift.String, _ request: GitHubContracts12.Orgs.Request.UpdateOrgSecurityProduct) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts12.Orgs: HTTP.Interface {}

extension GitHubContracts12.Orgs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
    }
}

extension GitHubContracts12.Orgs.UpdateOrgRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        HTTP.Body.json(GitHubContracts12.Orgs.Request.UpdateOrgRequest.self)
    }
}

extension GitHubContracts12.Orgs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
    }
}

extension GitHubContracts12.Orgs.UpdateOrgSecurityProduct: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except(
            "orgs/{}/actions/hosted-runners",
            "orgs/{}/actions/policies",
            "orgs/{}/actions/runner-groups",
            "orgs/{}/actions/variables",
            "orgs/{}/agents/variables",
            "orgs/{}/attestations/bulk-list",
            "orgs/{}/attestations/delete-request",
            "orgs/{}/code-security/configurations",
            "orgs/{}/personal-access-token-requests/{}",
            "orgs/{}/personal-access-tokens/{}",
            "orgs/{}/properties/installations",
            "orgs/{}/secret-scanning/custom-patterns",
            "orgs/{}/settings/network-configurations"
        )
        "orgs"
        \.org
        \.securityProduct
        \.enablement
        HTTP.Body.json(GitHubContracts12.Orgs.Request.UpdateOrgSecurityProduct.self)
    }
}

extension GitHubContracts12.Orgs {
    public enum Request {}
}

extension GitHubContracts12.Orgs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOrgRequest: Hashable, Sendable, JSON.Coded {
        public var billingEmail: Swift.String?
        public var company: Swift.String?
        public var email: Swift.String?
        public var twitterUsername: Swift.String?
        public var location: Swift.String?
        public var name: Swift.String?
        public var description: Swift.String?
        public var hasOrganizationProjects: Bool?
        public var hasRepositoryProjects: Bool?
        public var defaultRepositoryPermission: GitHubContracts12.Orgs.Request.UpdateOrgRequest.DefaultRepositoryPermission?
        public var membersCanCreateRepositories: Bool?
        public var membersCanCreateInternalRepositories: Bool?
        public var membersCanCreatePrivateRepositories: Bool?
        public var membersCanCreatePublicRepositories: Bool?
        public var membersAllowedRepositoryCreationType: GitHubContracts12.Orgs.Request.UpdateOrgRequest.MembersAllowedRepositoryCreationType?
        public var membersCanCreatePages: Bool?
        public var membersCanCreatePublicPages: Bool?
        public var membersCanCreatePrivatePages: Bool?
        public var membersCanForkPrivateRepositories: Bool?
        public var webCommitSignoffRequired: Bool?
        public var blog: Swift.String?
        public var advancedSecurityEnabledForNewRepositories: Bool?
        public var dependabotAlertsEnabledForNewRepositories: Bool?
        public var dependabotSecurityUpdatesEnabledForNewRepositories: Bool?
        public var dependencyGraphEnabledForNewRepositories: Bool?
        public var secretScanningEnabledForNewRepositories: Bool?
        public var secretScanningPushProtectionEnabledForNewRepositories: Bool?
        public var secretScanningPushProtectionCustomLinkEnabled: Bool?
        public var secretScanningPushProtectionCustomLink: Swift.String?
        public var deployKeysEnabledForRepositories: Bool?

        public init(
            billingEmail: Swift.String? = nil,
            company: Swift.String? = nil,
            email: Swift.String? = nil,
            twitterUsername: Swift.String? = nil,
            location: Swift.String? = nil,
            name: Swift.String? = nil,
            description: Swift.String? = nil,
            hasOrganizationProjects: Bool? = nil,
            hasRepositoryProjects: Bool? = nil,
            defaultRepositoryPermission: GitHubContracts12.Orgs.Request.UpdateOrgRequest.DefaultRepositoryPermission? = nil,
            membersCanCreateRepositories: Bool? = nil,
            membersCanCreateInternalRepositories: Bool? = nil,
            membersCanCreatePrivateRepositories: Bool? = nil,
            membersCanCreatePublicRepositories: Bool? = nil,
            membersAllowedRepositoryCreationType: GitHubContracts12.Orgs.Request.UpdateOrgRequest.MembersAllowedRepositoryCreationType? = nil,
            membersCanCreatePages: Bool? = nil,
            membersCanCreatePublicPages: Bool? = nil,
            membersCanCreatePrivatePages: Bool? = nil,
            membersCanForkPrivateRepositories: Bool? = nil,
            webCommitSignoffRequired: Bool? = nil,
            blog: Swift.String? = nil,
            advancedSecurityEnabledForNewRepositories: Bool? = nil,
            dependabotAlertsEnabledForNewRepositories: Bool? = nil,
            dependabotSecurityUpdatesEnabledForNewRepositories: Bool? = nil,
            dependencyGraphEnabledForNewRepositories: Bool? = nil,
            secretScanningEnabledForNewRepositories: Bool? = nil,
            secretScanningPushProtectionEnabledForNewRepositories: Bool? = nil,
            secretScanningPushProtectionCustomLinkEnabled: Bool? = nil,
            secretScanningPushProtectionCustomLink: Swift.String? = nil,
            deployKeysEnabledForRepositories: Bool? = nil
        ) {
            self.billingEmail = billingEmail
            self.company = company
            self.email = email
            self.twitterUsername = twitterUsername
            self.location = location
            self.name = name
            self.description = description
            self.hasOrganizationProjects = hasOrganizationProjects
            self.hasRepositoryProjects = hasRepositoryProjects
            self.defaultRepositoryPermission = defaultRepositoryPermission
            self.membersCanCreateRepositories = membersCanCreateRepositories
            self.membersCanCreateInternalRepositories = membersCanCreateInternalRepositories
            self.membersCanCreatePrivateRepositories = membersCanCreatePrivateRepositories
            self.membersCanCreatePublicRepositories = membersCanCreatePublicRepositories
            self.membersAllowedRepositoryCreationType = membersAllowedRepositoryCreationType
            self.membersCanCreatePages = membersCanCreatePages
            self.membersCanCreatePublicPages = membersCanCreatePublicPages
            self.membersCanCreatePrivatePages = membersCanCreatePrivatePages
            self.membersCanForkPrivateRepositories = membersCanForkPrivateRepositories
            self.webCommitSignoffRequired = webCommitSignoffRequired
            self.blog = blog
            self.advancedSecurityEnabledForNewRepositories = advancedSecurityEnabledForNewRepositories
            self.dependabotAlertsEnabledForNewRepositories = dependabotAlertsEnabledForNewRepositories
            self.dependabotSecurityUpdatesEnabledForNewRepositories = dependabotSecurityUpdatesEnabledForNewRepositories
            self.dependencyGraphEnabledForNewRepositories = dependencyGraphEnabledForNewRepositories
            self.secretScanningEnabledForNewRepositories = secretScanningEnabledForNewRepositories
            self.secretScanningPushProtectionEnabledForNewRepositories = secretScanningPushProtectionEnabledForNewRepositories
            self.secretScanningPushProtectionCustomLinkEnabled = secretScanningPushProtectionCustomLinkEnabled
            self.secretScanningPushProtectionCustomLink = secretScanningPushProtectionCustomLink
            self.deployKeysEnabledForRepositories = deployKeysEnabledForRepositories
        }
    }
}

extension GitHubContracts12.Orgs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOrgSecurityProduct: Hashable, Sendable, JSON.Coded {
        public var querySuite: GitHubContracts12.Orgs.Request.UpdateOrgSecurityProduct.QuerySuite?

        public init(querySuite: GitHubContracts12.Orgs.Request.UpdateOrgSecurityProduct.QuerySuite? = nil) {
            self.querySuite = querySuite
        }
    }
}

extension GitHubContracts12.Orgs.Request.UpdateOrgRequest.DefaultRepositoryPermission {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            case "admin": .admin
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .admin: "admin"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension GitHubContracts12.Orgs.Request.UpdateOrgRequest.MembersAllowedRepositoryCreationType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "private": .`private`
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .`private`: "private"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension GitHubContracts12.Orgs.Request.UpdateOrgRequest {
    public enum DefaultRepositoryPermission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case admin
        case none
        case other(Swift.String)
    }
}

extension GitHubContracts12.Orgs.Request.UpdateOrgRequest {
    public enum MembersAllowedRepositoryCreationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case `private`
        case none
        case other(Swift.String)
    }
}

extension GitHubContracts12.Orgs.Request.UpdateOrgSecurityProduct.QuerySuite {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "extended": .extended
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .`default`: "default"
        case .extended: "extended"
        case .other(let value): value
        }
    }
}

extension GitHubContracts12.Orgs.Request.UpdateOrgSecurityProduct {
    public enum QuerySuite: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case extended
        case other(Swift.String)
    }
}

extension GitHubContracts12.Orgs {
    public typealias Actions = GitHubContracts1.Orgs.Actions
}

extension GitHubContracts12.Orgs {
    public typealias Agents = GitHubContracts1.Orgs.Agents
}

extension GitHubContracts12.Orgs {
    public typealias Artifacts = GitHubContracts1.Orgs.Artifacts
}

extension GitHubContracts12.Orgs {
    public typealias Attestations = GitHubContracts1.Orgs.Attestations
}

extension GitHubContracts12.Orgs {
    public typealias Blocks = GitHubContracts1.Orgs.Blocks
}

extension GitHubContracts12.Orgs {
    public typealias Campaigns = GitHubContracts1.Orgs.Campaigns
}

extension GitHubContracts12.Orgs {
    public typealias CodeScanning = GitHubContracts1.Orgs.CodeScanning
}

extension GitHubContracts12.Orgs {
    public typealias CodeSecurity = GitHubContracts2.Orgs.CodeSecurity
}

extension GitHubContracts12.Orgs {
    public typealias Codespaces = GitHubContracts2.Orgs.Codespaces
}

extension GitHubContracts12.Orgs {
    public typealias CopilotSpaces = GitHubContracts2.Orgs.CopilotSpaces
}

extension GitHubContracts12.Orgs {
    public typealias Copilot = GitHubContracts2.Orgs.Copilot
}

extension GitHubContracts12.Orgs {
    public typealias Dependabot = GitHubContracts2.Orgs.Dependabot
}

extension GitHubContracts12.Orgs {
    public typealias Docker = GitHubContracts2.Orgs.Docker
}

extension GitHubContracts12.Orgs {
    public typealias Events = GitHubContracts2.Orgs.Events
}

extension GitHubContracts12.Orgs {
    public typealias FailedInvitations = GitHubContracts2.Orgs.FailedInvitations
}

extension GitHubContracts12.Orgs {
    public typealias Hooks = GitHubContracts2.Orgs.Hooks
}

extension GitHubContracts12.Orgs {
    public typealias Insights = GitHubContracts2.Orgs.Insights
}

extension GitHubContracts12.Orgs {
    public typealias Installation = GitHubContracts2.Orgs.Installation
}

extension GitHubContracts12.Orgs {
    public typealias Installations = GitHubContracts2.Orgs.Installations
}

extension GitHubContracts12.Orgs {
    public typealias InteractionLimits = GitHubContracts2.Orgs.InteractionLimits
}

extension GitHubContracts12.Orgs {
    public typealias Invitations = GitHubContracts2.Orgs.Invitations
}

extension GitHubContracts12.Orgs {
    public typealias IssueFields = GitHubContracts2.Orgs.IssueFields
}

extension GitHubContracts12.Orgs {
    public typealias IssueTypes = GitHubContracts2.Orgs.IssueTypes
}

extension GitHubContracts12.Orgs {
    public typealias Issues = GitHubContracts2.Orgs.Issues
}

extension GitHubContracts12.Orgs {
    public typealias Members = GitHubContracts2.Orgs.Members
}

extension GitHubContracts12.Orgs {
    public typealias Memberships = GitHubContracts2.Orgs.Memberships
}

extension GitHubContracts12.Orgs {
    public typealias Migrations = GitHubContracts2.Orgs.Migrations
}

extension GitHubContracts12.Orgs {
    public typealias OrganizationRoles = GitHubContracts3.Orgs.OrganizationRoles
}

extension GitHubContracts12.Orgs {
    public typealias OutsideCollaborators = GitHubContracts3.Orgs.OutsideCollaborators
}

extension GitHubContracts12.Orgs {
    public typealias Packages = GitHubContracts3.Orgs.Packages
}

extension GitHubContracts12.Orgs {
    public typealias PersonalAccessTokenRequests = GitHubContracts3.Orgs.PersonalAccessTokenRequests
}

extension GitHubContracts12.Orgs {
    public typealias PersonalAccessTokens = GitHubContracts3.Orgs.PersonalAccessTokens
}

extension GitHubContracts12.Orgs {
    public typealias PrivateRegistries = GitHubContracts3.Orgs.PrivateRegistries
}

extension GitHubContracts12.Orgs {
    public typealias ProjectsV2 = GitHubContracts3.Orgs.ProjectsV2
}

extension GitHubContracts12.Orgs {
    public typealias Properties = GitHubContracts3.Orgs.Properties
}

extension GitHubContracts12.Orgs {
    public typealias PublicMembers = GitHubContracts3.Orgs.PublicMembers
}

extension GitHubContracts12.Orgs {
    public typealias Repos = GitHubContracts3.Orgs.Repos
}

extension GitHubContracts12.Orgs {
    public typealias Rulesets = GitHubContracts3.Orgs.Rulesets
}

extension GitHubContracts12.Orgs {
    public typealias SecretScanning = GitHubContracts3.Orgs.SecretScanning
}

extension GitHubContracts12.Orgs {
    public typealias SecurityAdvisories = GitHubContracts3.Orgs.SecurityAdvisories
}

extension GitHubContracts12.Orgs {
    public typealias SecurityManagers = GitHubContracts3.Orgs.SecurityManagers
}

extension GitHubContracts12.Orgs {
    public typealias Settings = GitHubContracts3.Orgs.Settings
}

extension GitHubContracts12.Orgs {
    public typealias Teams = GitHubContracts3.Orgs.Teams
}
