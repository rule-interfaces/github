public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts7.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rulesets: Rulesets.Interface, Sendable {
        public protocol Interface {
            var ruleSuites: GitHubContracts7.Repos.Rulesets.RuleSuites { get }
            var history: GitHubContracts7.Repos.Rulesets.History { get }
            func list(owner: Swift.String, repo: Swift.String, _ query: GitHubContracts7.Repos.Rulesets.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.RepositoryRuleset]
            func create(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts7.Repos.Rulesets.Request.Create) async throws(GitHub.Failure) -> GitHub.RepositoryRuleset
            func get(owner: Swift.String, repo: Swift.String, rulesetId: Int64, _ query: GitHubContracts7.Repos.Rulesets.Request.GetQuery) async throws(GitHub.Failure) -> GitHub.RepositoryRuleset
            func replace(owner: Swift.String, repo: Swift.String, rulesetId: Int64, _ request: GitHubContracts7.Repos.Rulesets.Request.Replace) async throws(GitHub.Failure) -> GitHub.RepositoryRuleset
            func delete(owner: Swift.String, repo: Swift.String, rulesetId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts7.Repos.Rulesets: HTTP.Interface {}

extension GitHubContracts7.Repos.Rulesets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "rulesets"
        HTTP.Query.form(GitHubContracts7.Repos.Rulesets.Request.ListQuery.self)
    }
}

extension GitHubContracts7.Repos.Rulesets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "rulesets"
        HTTP.Body.json(GitHubContracts7.Repos.Rulesets.Request.Create.self)
    }
}

extension GitHubContracts7.Repos.Rulesets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/rulesets/rule-suites")
        "repos"
        \.owner
        \.repo
        "rulesets"
        \.rulesetId
        HTTP.Query.form(GitHubContracts7.Repos.Rulesets.Request.GetQuery.self)
    }
}

extension GitHubContracts7.Repos.Rulesets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "rulesets"
        \.rulesetId
        HTTP.Body.json(GitHubContracts7.Repos.Rulesets.Request.Replace.self)
    }
}

extension GitHubContracts7.Repos.Rulesets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "rulesets"
        \.rulesetId
    }
}

extension GitHubContracts7.Repos.Rulesets {
    public enum Request {}
}

extension GitHubContracts7.Repos.Rulesets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var includesParents: Bool?
        public var targets: Swift.String?

        public init(perPage: Int64? = nil, page: Int64? = nil, includesParents: Bool? = nil, targets: Swift.String? = nil) {
            self.perPage = perPage
            self.page = page
            self.includesParents = includesParents
            self.targets = targets
        }
    }
}

extension GitHubContracts7.Repos.Rulesets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var enforcement: GitHubContracts7.Repos.Rulesets.Request.Create.Enforcement
        public var target: GitHubContracts7.Repos.Rulesets.Request.Create.Target?
        public var bypassActors: [GitHub.RepositoryRulesetBypassActor]?
        public var conditions: GitHub.RepositoryRulesetConditions?
        public var rules: [GitHub.RepositoryRule]?

        public init(
            name: Swift.String,
            enforcement: GitHubContracts7.Repos.Rulesets.Request.Create.Enforcement,
            target: GitHubContracts7.Repos.Rulesets.Request.Create.Target? = nil,
            bypassActors: [GitHub.RepositoryRulesetBypassActor]? = nil,
            conditions: GitHub.RepositoryRulesetConditions? = nil,
            rules: [GitHub.RepositoryRule]? = nil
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

extension GitHubContracts7.Repos.Rulesets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includesParents: Bool?

        public init(includesParents: Bool? = nil) {
            self.includesParents = includesParents
        }
    }
}

extension GitHubContracts7.Repos.Rulesets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var target: GitHubContracts7.Repos.Rulesets.Request.Replace.Target?
        public var enforcement: GitHubContracts7.Repos.Rulesets.Request.Replace.Enforcement?
        public var bypassActors: [GitHub.RepositoryRulesetBypassActor]?
        public var conditions: GitHub.RepositoryRulesetConditions?
        public var rules: [GitHub.RepositoryRule]?

        public init(
            name: Swift.String? = nil,
            target: GitHubContracts7.Repos.Rulesets.Request.Replace.Target? = nil,
            enforcement: GitHubContracts7.Repos.Rulesets.Request.Replace.Enforcement? = nil,
            bypassActors: [GitHub.RepositoryRulesetBypassActor]? = nil,
            conditions: GitHub.RepositoryRulesetConditions? = nil,
            rules: [GitHub.RepositoryRule]? = nil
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

extension GitHubContracts7.Repos.Rulesets.Request.Create.Target {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "branch": .branch
            case "tag": .tag
            case "push": .push
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .branch: "branch"
        case .tag: "tag"
        case .push: "push"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.Rulesets.Request.Create.Enforcement {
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

extension GitHubContracts7.Repos.Rulesets.Request.Create {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case branch
        case tag
        case push
        case other(Swift.String)
    }
}

extension GitHubContracts7.Repos.Rulesets.Request.Create {
    public enum Enforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case active
        case evaluate
        case other(Swift.String)
    }
}

extension GitHubContracts7.Repos.Rulesets.Request.Replace.Target {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "branch": .branch
            case "tag": .tag
            case "push": .push
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .branch: "branch"
        case .tag: "tag"
        case .push: "push"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.Rulesets.Request.Replace.Enforcement {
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

extension GitHubContracts7.Repos.Rulesets.Request.Replace {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case branch
        case tag
        case push
        case other(Swift.String)
    }
}

extension GitHubContracts7.Repos.Rulesets.Request.Replace {
    public enum Enforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case active
        case evaluate
        case other(Swift.String)
    }
}
