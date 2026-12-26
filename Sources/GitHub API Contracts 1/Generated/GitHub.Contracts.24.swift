public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts1.Orgs.Actions.Permissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SelfHostedRunners: SelfHostedRunners.Interface, Sendable {
        public protocol Interface {
            var repositories: GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories { get }
            func get(org: Swift.String) async throws(GitHub.Failure) -> GitHub.SelfHostedRunnersSettings
            func replace(org: Swift.String, _ request: GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/permissions/self-hosted-runners"
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "actions/permissions/self-hosted-runners"
        HTTP.Body.json(GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Request.Replace.self)
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabledRepositories: GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Request.Replace.EnabledRepositories

        public init(enabledRepositories: GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Request.Replace.EnabledRepositories) {
            self.enabledRepositories = enabledRepositories
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Request.Replace.EnabledRepositories {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "selected": .selected
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .selected: "selected"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Request.Replace {
    public enum EnabledRepositories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case selected
        case none
        case other(Swift.String)
    }
}
