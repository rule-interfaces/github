public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueSuggestion: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var issueId: Int64
        public var action: GitHub.IssueSuggestion.Action
        public var state: GitHub.IssueSuggestion.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var targetId: Int64?
        public var targetValue: GitHub.IssueSuggestion.TargetValue?
        public var rationale: Swift.String?
        public var confidence: GitHub.IssueSuggestion.Confidence?
        public var actorId: Int64?
        public var issueEventId: Int64?
        public var resolvedBy: Int64?

        public init(
            id: Int64,
            issueId: Int64,
            action: GitHub.IssueSuggestion.Action,
            state: GitHub.IssueSuggestion.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            targetId: Int64? = nil,
            targetValue: GitHub.IssueSuggestion.TargetValue? = nil,
            rationale: Swift.String? = nil,
            confidence: GitHub.IssueSuggestion.Confidence? = nil,
            actorId: Int64? = nil,
            issueEventId: Int64? = nil,
            resolvedBy: Int64? = nil
        ) {
            self.id = id
            self.issueId = issueId
            self.action = action
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.targetId = targetId
            self.targetValue = targetValue
            self.rationale = rationale
            self.confidence = confidence
            self.actorId = actorId
            self.issueEventId = issueEventId
            self.resolvedBy = resolvedBy
        }
    }
}

extension GitHub.IssueSuggestion.Action {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "set_type": .setType
            case "add_label": .addLabel
            case "add_field": .addField
            case "add_assignee": .addAssignee
            case "close_issue": .closeIssue
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .setType: "set_type"
        case .addLabel: "add_label"
        case .addField: "add_field"
        case .addAssignee: "add_assignee"
        case .closeIssue: "close_issue"
        case .other(let value): value
        }
    }
}

extension GitHub.IssueSuggestion.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "applied": .applied
            case "approved": .approved
            case "dismissed": .dismissed
            case "replaced": .replaced
            case "invalidated": .invalidated
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .pending: "pending"
        case .applied: "applied"
        case .approved: "approved"
        case .dismissed: "dismissed"
        case .replaced: "replaced"
        case .invalidated: "invalidated"
        case .other(let value): value
        }
    }
}

extension GitHub.IssueSuggestion.TargetValue {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Swift.String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(Swift.String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.IssueSuggestion.Confidence {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "LOW": .low
            case "MEDIUM": .medium
            case "HIGH": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .high: "HIGH"
        case .other(let value): value
        }
    }
}

extension GitHub.IssueSuggestion {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case setType
        case addLabel
        case addField
        case addAssignee
        case closeIssue
        case other(Swift.String)
    }
}

extension GitHub.IssueSuggestion {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case applied
        case approved
        case dismissed
        case replaced
        case invalidated
        case other(Swift.String)
    }
}

extension GitHub.IssueSuggestion {
    public enum TargetValue: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([Swift.String])
        case other(JSON)
    }
}

extension GitHub.IssueSuggestion {
    public enum Confidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(Swift.String)
    }
}
