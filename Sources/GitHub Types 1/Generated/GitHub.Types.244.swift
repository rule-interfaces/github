public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NullableIssueEventIntent: Hashable, Sendable, JSON.Coded {
        public var rationale: Swift.String?
        public var confidence: GitHub.NullableIssueEventIntent.Confidence?

        public init(rationale: Swift.String? = nil, confidence: GitHub.NullableIssueEventIntent.Confidence? = nil) {
            self.rationale = rationale
            self.confidence = confidence
        }
    }
}

extension GitHub.NullableIssueEventIntent.Confidence {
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

extension GitHub.NullableIssueEventIntent {
    public enum Confidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(Swift.String)
    }
}
