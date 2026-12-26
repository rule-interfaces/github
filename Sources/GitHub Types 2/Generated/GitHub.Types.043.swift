public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleSuite: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var actorId: Int64?
        public var actorName: Swift.String?
        public var beforeSha: Swift.String?
        public var afterSha: Swift.String?
        public var ref: Swift.String?
        public var repositoryId: Int64?
        public var repositoryName: Swift.String?
        public var pushedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var result: GitHub.RuleSuite.Result?
        public var evaluationResult: GitHub.RuleSuite.EvaluationResult?
        public var ruleEvaluations: [GitHub.RuleSuite.RuleEvaluations]?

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
            result: GitHub.RuleSuite.Result? = nil,
            evaluationResult: GitHub.RuleSuite.EvaluationResult? = nil,
            ruleEvaluations: [GitHub.RuleSuite.RuleEvaluations]? = nil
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
            self.ruleEvaluations = ruleEvaluations
        }
    }
}

extension GitHub.RuleSuite.Result {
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

extension GitHub.RuleSuite.EvaluationResult {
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

extension GitHub.RuleSuite.RuleEvaluations.Enforcement {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "active": .active
            case "evaluate": .evaluate
            case "deleted ruleset": .deletedRuleset
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .active: "active"
        case .evaluate: "evaluate"
        case .deletedRuleset: "deleted ruleset"
        case .other(let value): value
        }
    }
}

extension GitHub.RuleSuite.RuleEvaluations.Result {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "pass": .pass
            case "fail": .fail
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .pass: "pass"
        case .fail: "fail"
        case .other(let value): value
        }
    }
}

extension GitHub.RuleSuite.RuleEvaluations.Metadata {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["rule_type"] == .string("pull_request") { return .ruleSuitePullRequest(try GitHub.RuleSuitePullRequest.coder.parse(json: json)) }
                if json.isObject && json["rule_type"] == .string("required_status_checks") { return .ruleSuiteRequiredStatusChecks(try GitHub.RuleSuiteRequiredStatusChecks.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ruleSuitePullRequest(let value): try GitHub.RuleSuitePullRequest.coder.json(value)
                case .ruleSuiteRequiredStatusChecks(let value): try GitHub.RuleSuiteRequiredStatusChecks.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.RuleSuite.RuleEvaluations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleSource: Hashable, Sendable, JSON.Coded {
        public var type: Swift.String?
        public var id: Int64?
        public var name: Swift.String?

        public init(type: Swift.String? = nil, id: Int64? = nil, name: Swift.String? = nil) {
            self.type = type
            self.id = id
            self.name = name
        }
    }
}

extension GitHub.RuleSuite.RuleEvaluations {
    public enum Enforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case evaluate
        case deletedRuleset
        case other(Swift.String)
    }
}

extension GitHub.RuleSuite.RuleEvaluations {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case other(Swift.String)
    }
}

extension GitHub.RuleSuite.RuleEvaluations {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case ruleSuitePullRequest(GitHub.RuleSuitePullRequest)
        indirect case ruleSuiteRequiredStatusChecks(GitHub.RuleSuiteRequiredStatusChecks)
        case other(JSON)
    }
}

extension GitHub.RuleSuite {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case bypass
        case other(Swift.String)
    }
}

extension GitHub.RuleSuite {
    public enum EvaluationResult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case bypass
        case other(Swift.String)
    }
}

extension GitHub.RuleSuite {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleEvaluations: Hashable, Sendable, JSON.Coded {
        public var ruleSource: GitHub.RuleSuite.RuleEvaluations.RuleSource?
        public var enforcement: GitHub.RuleSuite.RuleEvaluations.Enforcement?
        public var result: GitHub.RuleSuite.RuleEvaluations.Result?
        public var ruleType: Swift.String?
        public var metadata: GitHub.RuleSuite.RuleEvaluations.Metadata?
        public var details: Swift.String?

        public init(
            ruleSource: GitHub.RuleSuite.RuleEvaluations.RuleSource? = nil,
            enforcement: GitHub.RuleSuite.RuleEvaluations.Enforcement? = nil,
            result: GitHub.RuleSuite.RuleEvaluations.Result? = nil,
            ruleType: Swift.String? = nil,
            metadata: GitHub.RuleSuite.RuleEvaluations.Metadata? = nil,
            details: Swift.String? = nil
        ) {
            self.ruleSource = ruleSource
            self.enforcement = enforcement
            self.result = result
            self.ruleType = ruleType
            self.metadata = metadata
            self.details = details
        }
    }
}
