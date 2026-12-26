public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts3.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rulesets: Rulesets.Interface, Sendable {
        public protocol Interface {
            var ruleSuites: GitHubContracts3.Orgs.Rulesets.RuleSuites { get }
            var history: GitHubContracts3.Orgs.Rulesets.History { get }
            func list(org: Swift.String, _ query: GitHubContracts3.Orgs.Rulesets.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.RepositoryRuleset]
            func create(org: Swift.String, _ request: GitHubContracts3.Orgs.Rulesets.Request.Create) async throws(GitHub.Failure) -> GitHub.RepositoryRuleset
            func get(org: Swift.String, rulesetId: Int64) async throws(GitHub.Failure) -> GitHub.RepositoryRuleset
            func replace(org: Swift.String, rulesetId: Int64, _ request: GitHubContracts3.Orgs.Rulesets.Request.Replace) async throws(GitHub.Failure) -> GitHub.RepositoryRuleset
            func delete(org: Swift.String, rulesetId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts3.Orgs.Rulesets: HTTP.Interface {}

extension GitHubContracts3.Orgs.Rulesets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "rulesets"
        HTTP.Query.form(GitHubContracts3.Orgs.Rulesets.Request.ListQuery.self)
    }
}

extension GitHubContracts3.Orgs.Rulesets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "rulesets"
        HTTP.Body.json(GitHubContracts3.Orgs.Rulesets.Request.Create.self)
    }
}

extension GitHubContracts3.Orgs.Rulesets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("orgs/{}/rulesets/rule-suites")
        "orgs"
        \.org
        "rulesets"
        \.rulesetId
    }
}

extension GitHubContracts3.Orgs.Rulesets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "rulesets"
        \.rulesetId
        HTTP.Body.json(GitHubContracts3.Orgs.Rulesets.Request.Replace.self)
    }
}

extension GitHubContracts3.Orgs.Rulesets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "rulesets"
        \.rulesetId
    }
}

extension GitHubContracts3.Orgs.Rulesets {
    public enum Request {}
}

extension GitHubContracts3.Orgs.Rulesets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var targets: Swift.String?

        public init(perPage: Int64? = nil, page: Int64? = nil, targets: Swift.String? = nil) {
            self.perPage = perPage
            self.page = page
            self.targets = targets
        }
    }
}

extension GitHubContracts3.Orgs.Rulesets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var enforcement: GitHubContracts3.Orgs.Rulesets.Request.Create.Enforcement
        public var target: GitHubContracts3.Orgs.Rulesets.Request.Create.Target?
        public var bypassActors: [GitHub.RepositoryRulesetBypassActor]?
        public var conditions: GitHub.OrgRulesetConditions?
        public var rules: [GitHub.OrgRules]?

        public init(
            name: Swift.String,
            enforcement: GitHubContracts3.Orgs.Rulesets.Request.Create.Enforcement,
            target: GitHubContracts3.Orgs.Rulesets.Request.Create.Target? = nil,
            bypassActors: [GitHub.RepositoryRulesetBypassActor]? = nil,
            conditions: GitHub.OrgRulesetConditions? = nil,
            rules: [GitHub.OrgRules]? = nil
        ) {
            self.name = name
            self.enforcement = enforcement
            self.target = target
            self.bypassActors = bypassActors
            self.conditions = conditions
            self.rules = rules
        }
    }
}

extension GitHubContracts3.Orgs.Rulesets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var target: GitHubContracts3.Orgs.Rulesets.Request.Replace.Target?
        public var enforcement: GitHubContracts3.Orgs.Rulesets.Request.Replace.Enforcement?
        public var bypassActors: [GitHub.RepositoryRulesetBypassActor]?
        public var conditions: GitHub.OrgRulesetConditions?
        public var rules: [GitHub.OrgRules]?

        public init(
            name: Swift.String? = nil,
            target: GitHubContracts3.Orgs.Rulesets.Request.Replace.Target? = nil,
            enforcement: GitHubContracts3.Orgs.Rulesets.Request.Replace.Enforcement? = nil,
            bypassActors: [GitHub.RepositoryRulesetBypassActor]? = nil,
            conditions: GitHub.OrgRulesetConditions? = nil,
            rules: [GitHub.OrgRules]? = nil
        ) {
            self.name = name
            self.target = target
            self.enforcement = enforcement
            self.bypassActors = bypassActors
            self.conditions = conditions
            self.rules = rules
        }
    }
}

extension GitHubContracts3.Orgs.Rulesets.Request.Create.Target {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "branch": .branch
            case "tag": .tag
            case "push": .push
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .branch: "branch"
        case .tag: "tag"
        case .push: "push"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.Rulesets.Request.Create.Enforcement {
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

extension GitHubContracts3.Orgs.Rulesets.Request.Create {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case branch
        case tag
        case push
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.Rulesets.Request.Create {
    public enum Enforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case active
        case evaluate
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.Rulesets.Request.Replace.Target {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "branch": .branch
            case "tag": .tag
            case "push": .push
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .branch: "branch"
        case .tag: "tag"
        case .push: "push"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.Rulesets.Request.Replace.Enforcement {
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

extension GitHubContracts3.Orgs.Rulesets.Request.Replace {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case branch
        case tag
        case push
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.Rulesets.Request.Replace {
    public enum Enforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case active
        case evaluate
        case other(Swift.String)
    }
}
