public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAutofix: Hashable, Sendable, JSON.Coded {
        public var status: GitHub.CodeScanningAutofix.Status
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: Swift.String?

        public init(status: GitHub.CodeScanningAutofix.Status, startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, description: Swift.String? = nil) {
            self.status = status
            self.startedAt = startedAt
            self.description = description
        }
    }
}

extension GitHub.CodeScanningAutofix.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "error": .error
            case "success": .success
            case "outdated": .outdated
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .pending: "pending"
        case .error: "error"
        case .success: "success"
        case .outdated: "outdated"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeScanningAutofix {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case error
        case success
        case outdated
        case other(Swift.String)
    }
}
