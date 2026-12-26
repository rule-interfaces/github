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

extension GitHubContracts4.Repos.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            var access: GitHubContracts4.Repos.Actions.Permissions.Access { get }
            var artifactAndLogRetention: GitHubContracts4.Repos.Actions.Permissions.ArtifactAndLogRetention { get }
            var forkPrContributorApproval: GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval { get }
            var forkPrWorkflowsPrivateRepos: GitHubContracts4.Repos.Actions.Permissions.ForkPrWorkflowsPrivateRepos { get }
            var selectedActions: GitHubContracts4.Repos.Actions.Permissions.SelectedActions { get }
            var workflow: GitHubContracts4.Repos.Actions.Permissions.Workflow { get }
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.ActionsRepositoryPermissions
            func replace(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts4.Repos.Actions.Permissions.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Actions.Permissions: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Permissions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/permissions"
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "actions/permissions"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Permissions.Request.Replace.self)
    }
}

extension GitHubContracts4.Repos.Actions.Permissions {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var allowedActions: GitHubContracts4.Repos.Actions.Permissions.Request.Replace.AllowedActions?
        public var shaPinningRequired: Bool?

        public init(enabled: Bool, allowedActions: GitHubContracts4.Repos.Actions.Permissions.Request.Replace.AllowedActions? = nil, shaPinningRequired: Bool? = nil) {
            self.enabled = enabled
            self.allowedActions = allowedActions
            self.shaPinningRequired = shaPinningRequired
        }
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.Request.Replace.AllowedActions {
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

extension GitHubContracts4.Repos.Actions.Permissions.Request.Replace {
    public enum AllowedActions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case localOnly
        case selected
        case other(Swift.String)
    }
}
