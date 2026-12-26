public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts4.Repos.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts4.Repos.Actions.Policies.Request.ListQuery
            ) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Policies.Reply.List
            func create(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts4.Repos.Actions.Policies.Request.Create) async throws(GitHub.Failure) -> GitHub.ActionsPolicy
            func get(owner: Swift.String, repo: Swift.String, policyId: Int64) async throws(GitHub.Failure) -> GitHub.ActionsPolicy
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                policyId: Int64,
                _ request: GitHubContracts4.Repos.Actions.Policies.Request.Replace
            ) async throws(GitHub.Failure) -> GitHub.ActionsPolicy
            func delete(owner: Swift.String, repo: Swift.String, policyId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Actions.Policies: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/policies"
        HTTP.Query.form(GitHubContracts4.Repos.Actions.Policies.Request.ListQuery.self)
    }
}

extension GitHubContracts4.Repos.Actions.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "actions/policies"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Policies.Request.Create.self)
    }
}

extension GitHubContracts4.Repos.Actions.Policies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/policies"
        \.policyId
    }
}

extension GitHubContracts4.Repos.Actions.Policies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "actions/policies"
        \.policyId
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Policies.Request.Replace.self)
    }
}

extension GitHubContracts4.Repos.Actions.Policies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "actions/policies"
        \.policyId
    }
}

extension GitHubContracts4.Repos.Actions.Policies {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Policies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var hasParents: Bool?

        public init(perPage: Int64? = nil, page: Int64? = nil, hasParents: Bool? = nil) {
            self.perPage = perPage
            self.page = page
            self.hasParents = hasParents
        }
    }
}

extension GitHubContracts4.Repos.Actions.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var enforcement: GitHubContracts4.Repos.Actions.Policies.Request.Create.Enforcement
        public var conditions: GitHub.ActionsPolicyRepoConditions?
        public var rules: [GitHub.ActionsRule]?

        public init(
            name: Swift.String,
            enforcement: GitHubContracts4.Repos.Actions.Policies.Request.Create.Enforcement,
            conditions: GitHub.ActionsPolicyRepoConditions? = nil,
            rules: [GitHub.ActionsRule]? = nil
        ) {
            self.name = name
            self.enforcement = enforcement
            self.conditions = conditions
            self.rules = rules
        }
    }
}

extension GitHubContracts4.Repos.Actions.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var enforcement: GitHubContracts4.Repos.Actions.Policies.Request.Replace.Enforcement?
        public var conditions: GitHub.ActionsPolicyRepoConditions?
        public var rules: [GitHub.ActionsRule]?

        public init(
            name: Swift.String? = nil,
            enforcement: GitHubContracts4.Repos.Actions.Policies.Request.Replace.Enforcement? = nil,
            conditions: GitHub.ActionsPolicyRepoConditions? = nil,
            rules: [GitHub.ActionsRule]? = nil
        ) {
            self.name = name
            self.enforcement = enforcement
            self.conditions = conditions
            self.rules = rules
        }
    }
}

extension GitHubContracts4.Repos.Actions.Policies {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Actions.Policies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var policies: [GitHub.ActionsPolicy]

        public init(totalCount: Int64, policies: [GitHub.ActionsPolicy]) {
            self.totalCount = totalCount
            self.policies = policies
        }
    }
}

extension GitHubContracts4.Repos.Actions.Policies.Request.Create.Enforcement {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "active": .active
            case "evaluate": .evaluate
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .disabled: "disabled"
        case .active: "active"
        case .evaluate: "evaluate"
        case .other(let value): value
        }
    }
}

extension GitHubContracts4.Repos.Actions.Policies.Request.Create {
    public enum Enforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case active
        case evaluate
        case other(Swift.String)
    }
}

extension GitHubContracts4.Repos.Actions.Policies.Request.Replace.Enforcement {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "active": .active
            case "evaluate": .evaluate
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .disabled: "disabled"
        case .active: "active"
        case .evaluate: "evaluate"
        case .other(let value): value
        }
    }
}

extension GitHubContracts4.Repos.Actions.Policies.Request.Replace {
    public enum Enforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case active
        case evaluate
        case other(Swift.String)
    }
}
