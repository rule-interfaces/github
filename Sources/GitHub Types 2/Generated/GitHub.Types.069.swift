public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeQualityFinding: Hashable, Sendable, JSON.Coded {
        public var number: Int64
        public var state: GitHub.CodeQualityFinding.State
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var rule: GitHub.CodeQualityFindingRule
        public var location: GitHub.CodeQualityFindingLocation
        public var message: GitHub.CodeQualityFindingMessage
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            number: Int64,
            state: GitHub.CodeQualityFinding.State,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            rule: GitHub.CodeQualityFindingRule,
            location: GitHub.CodeQualityFindingLocation,
            message: GitHub.CodeQualityFindingMessage,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.number = number
            self.state = state
            self.url = url
            self.rule = rule
            self.location = location
            self.message = message
            self.createdAt = createdAt
        }
    }
}

extension GitHub.CodeQualityFinding.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "open": .open
            case "dismissed": .dismissed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .open: "open"
        case .dismissed: "dismissed"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeQualityFinding {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case dismissed
        case other(Swift.String)
    }
}
