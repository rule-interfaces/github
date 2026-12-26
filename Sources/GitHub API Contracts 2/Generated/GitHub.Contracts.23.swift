public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts2.Orgs.Copilot.CodingAgent {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            var repositories: GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories { get }
            func get(org: Swift.String) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Reply.Get
            func replace(org: Swift.String, _ request: GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions: HTTP.Interface {}

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "copilot/coding-agent/permissions"
    }
}

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "copilot/coding-agent/permissions"
        HTTP.Body.json(GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Request.Replace.self)
    }
}

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabledRepositories: GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Request.Replace.EnabledRepositories

        public init(enabledRepositories: GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Request.Replace.EnabledRepositories) {
            self.enabledRepositories = enabledRepositories
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var enabledRepositories: GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Reply.Get.EnabledRepositories
        public var selectedRepositoriesUrl: Swift.String?

        public init(enabledRepositories: GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Reply.Get.EnabledRepositories, selectedRepositoriesUrl: Swift.String? = nil) {
            self.enabledRepositories = enabledRepositories
            self.selectedRepositoriesUrl = selectedRepositoriesUrl
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Reply.Get.EnabledRepositories {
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

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Reply.Get {
    public enum EnabledRepositories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case selected
        case none
        case other(Swift.String)
    }
}

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Request.Replace.EnabledRepositories {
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

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Request.Replace {
    public enum EnabledRepositories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case selected
        case none
        case other(Swift.String)
    }
}
