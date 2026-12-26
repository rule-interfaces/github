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
    public struct Access: Access.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.ActionsWorkflowAccessToRepository
            func replace(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts4.Repos.Actions.Permissions.Access.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.Access: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Permissions.Access.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/permissions/access"
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.Access.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "actions/permissions/access"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Permissions.Access.Request.Replace.self)
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.Access {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Permissions.Access.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var accessLevel: GitHubContracts4.Repos.Actions.Permissions.Access.Request.Replace.AccessLevel

        public init(accessLevel: GitHubContracts4.Repos.Actions.Permissions.Access.Request.Replace.AccessLevel) {
            self.accessLevel = accessLevel
        }
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.Access.Request.Replace.AccessLevel {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "none": .none
            case "user": .user
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .none: "none"
        case .user: "user"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.Access.Request.Replace {
    public enum AccessLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case user
        case organization
        case other(Swift.String)
    }
}
