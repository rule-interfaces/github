public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHubContracts3.Orgs.Rulesets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RuleSuites: RuleSuites.Interface, Sendable {
        public protocol Interface {
            func list(org: Swift.String, _ query: GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.ListQuery) async throws(GitHub.Failure) -> [GitHubContracts3.Orgs.Rulesets.RuleSuites.Reply.List]
            func get(org: Swift.String, ruleSuiteId: Int64, _ query: GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.GetQuery) async throws(GitHub.Failure) -> GitHub.RuleSuite
        }
    }
}

extension GitHubContracts3.Orgs.Rulesets.RuleSuites: HTTP.Interface {}

extension GitHubContracts3.Orgs.Rulesets.RuleSuites.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "rulesets/rule-suites"
        HTTP.Query.form(GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.ListQuery.self)
    }
}

extension GitHubContracts3.Orgs.Rulesets.RuleSuites.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "rulesets/rule-suites"
        \.ruleSuiteId
        HTTP.Query.form(GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.GetQuery.self)
    }
}

extension GitHubContracts3.Orgs.Rulesets.RuleSuites {
    public enum Request {}
}

extension GitHubContracts3.Orgs.Rulesets.RuleSuites.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var ref: Swift.String?
        public var repositoryName: Swift.String?
        public var timePeriod: GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.ListQuery.TimePeriod?
        public var actorName: Swift.String?
        public var ruleSuiteResult: GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.ListQuery.RuleSuiteResult?
        public var evaluateStatus: GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.ListQuery.EvaluateStatus?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            ref: Swift.String? = nil,
            repositoryName: Swift.String? = nil,
            timePeriod: GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.ListQuery.TimePeriod? = nil,
            actorName: Swift.String? = nil,
            ruleSuiteResult: GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.ListQuery.RuleSuiteResult? = nil,
            evaluateStatus: GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.ListQuery.EvaluateStatus? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.ref = ref
            self.repositoryName = repositoryName
            self.timePeriod = timePeriod
            self.actorName = actorName
            self.ruleSuiteResult = ruleSuiteResult
            self.evaluateStatus = evaluateStatus
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts3.Orgs.Rulesets.RuleSuites.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeMetadata: Bool?

        public init(includeMetadata: Bool? = nil) {
            self.includeMetadata = includeMetadata
        }
    }
}

extension GitHubContracts3.Orgs.Rulesets.RuleSuites {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.Rulesets.RuleSuites.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var actorId: Int64?
        public var actorName: Swift.String?
        public var beforeSha: Swift.String?
        public var afterSha: Swift.String?
        public var ref: Swift.String?
        public var repositoryId: Int64?
        public var repositoryName: Swift.String?
        public var pushedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var result: GitHubContracts3.Orgs.Rulesets.RuleSuites.Reply.List.Result?
        public var evaluationResult: GitHubContracts3.Orgs.Rulesets.RuleSuites.Reply.List.EvaluationResult?

        public init(
            id: Int64? = nil,
            actorId: Int64? = nil,
            actorName: Swift.String? = nil,
            beforeSha: Swift.String? = nil,
            afterSha: Swift.String? = nil,
            ref: Swift.String? = nil,
            repositoryId: Int64? = nil,
            repositoryName: Swift.String? = nil,
            pushedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            result: GitHubContracts3.Orgs.Rulesets.RuleSuites.Reply.List.Result? = nil,
            evaluationResult: GitHubContracts3.Orgs.Rulesets.RuleSuites.Reply.List.EvaluationResult? = nil
        ) {
            self.id = id
            self.actorId = actorId
            self.actorName = actorName
            self.beforeSha = beforeSha
            self.afterSha = afterSha
            self.ref = ref
            self.repositoryId = repositoryId
            self.repositoryName = repositoryName
            self.pushedAt = pushedAt
            self.result = result
            self.evaluationResult = evaluationResult
        }
    }
}

extension GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.ListQuery.TimePeriod {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.ListQuery.RuleSuiteResult {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.ListQuery.EvaluateStatus {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.ListQuery {
    public enum TimePeriod: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hour
        case day
        case week
        case month
    }
}

extension GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.ListQuery {
    public enum RuleSuiteResult: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pass
        case fail
        case bypass
        case all
    }
}

extension GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.ListQuery {
    public enum EvaluateStatus: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case active
        case evaluate
    }
}

extension GitHubContracts3.Orgs.Rulesets.RuleSuites.Reply.List.Result {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "pass": .pass
            case "fail": .fail
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .pass: "pass"
        case .fail: "fail"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.Rulesets.RuleSuites.Reply.List.EvaluationResult {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "pass": .pass
            case "fail": .fail
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .pass: "pass"
        case .fail: "fail"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.Rulesets.RuleSuites.Reply.List {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case bypass
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.Rulesets.RuleSuites.Reply.List {
    public enum EvaluationResult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case bypass
        case other(Swift.String)
    }
}
