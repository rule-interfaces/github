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

extension GitHubContracts4.Repos.Actions.Permissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workflow: Workflow.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.ActionsGetDefaultWorkflowPermissions
            func replace(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts4.Repos.Actions.Permissions.Workflow.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.Workflow: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Permissions.Workflow.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/permissions/workflow"
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.Workflow.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "actions/permissions/workflow"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Permissions.Workflow.Request.Replace.self)
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.Workflow {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Permissions.Workflow.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var defaultWorkflowPermissions: GitHubContracts4.Repos.Actions.Permissions.Workflow.Request.Replace.DefaultWorkflowPermissions?
        public var canApprovePullRequestReviews: Bool?

        public init(defaultWorkflowPermissions: GitHubContracts4.Repos.Actions.Permissions.Workflow.Request.Replace.DefaultWorkflowPermissions? = nil, canApprovePullRequestReviews: Bool? = nil) {
            self.defaultWorkflowPermissions = defaultWorkflowPermissions
            self.canApprovePullRequestReviews = canApprovePullRequestReviews
        }
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.Workflow.Request.Replace.DefaultWorkflowPermissions {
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

extension GitHubContracts4.Repos.Actions.Permissions.Workflow.Request.Replace {
    public enum DefaultWorkflowPermissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}
