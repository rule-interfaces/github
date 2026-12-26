public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts1.Orgs.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            var artifactAndLogRetention: GitHubContracts1.Orgs.Actions.Permissions.ArtifactAndLogRetention { get }
            var forkPrContributorApproval: GitHubContracts1.Orgs.Actions.Permissions.ForkPrContributorApproval { get }
            var forkPrWorkflowsPrivateRepos: GitHubContracts1.Orgs.Actions.Permissions.ForkPrWorkflowsPrivateRepos { get }
            var repositories: GitHubContracts1.Orgs.Actions.Permissions.Repositories { get }
            var selectedActions: GitHubContracts1.Orgs.Actions.Permissions.SelectedActions { get }
            var selfHostedRunners: GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners { get }
            var workflow: GitHubContracts1.Orgs.Actions.Permissions.Workflow { get }
            func get(org: Swift.String) async throws(GitHub.Failure) -> GitHub.ActionsOrganizationPermissions
            func replace(org: Swift.String, _ request: GitHubContracts1.Orgs.Actions.Permissions.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.Permissions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/permissions"
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "actions/permissions"
        HTTP.Body.json(GitHubContracts1.Orgs.Actions.Permissions.Request.Replace.self)
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Actions.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabledRepositories: GitHubContracts1.Orgs.Actions.Permissions.Request.Replace.EnabledRepositories
        public var allowedActions: GitHubContracts1.Orgs.Actions.Permissions.Request.Replace.AllowedActions?
        public var shaPinningRequired: Bool?

        public init(
            enabledRepositories: GitHubContracts1.Orgs.Actions.Permissions.Request.Replace.EnabledRepositories,
            allowedActions: GitHubContracts1.Orgs.Actions.Permissions.Request.Replace.AllowedActions? = nil,
            shaPinningRequired: Bool? = nil
        ) {
            self.enabledRepositories = enabledRepositories
            self.allowedActions = allowedActions
            self.shaPinningRequired = shaPinningRequired
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.Request.Replace.EnabledRepositories {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "none": .none
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .none: "none"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.Request.Replace.AllowedActions {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "local_only": .localOnly
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .localOnly: "local_only"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.Request.Replace {
    public enum EnabledRepositories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case selected
        case other(Swift.String)
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.Request.Replace {
    public enum AllowedActions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case localOnly
        case selected
        case other(Swift.String)
    }
}
