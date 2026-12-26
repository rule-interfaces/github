public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningCustomPatternDryRunResult: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var status: GitHub.SecretScanningCustomPatternDryRunResult.Status
        public var matchCount: Int64
        public var customPatternVersion: Swift.String?
        public var reason: Swift.String?

        public init(
            id: Int64,
            name: Swift.String,
            status: GitHub.SecretScanningCustomPatternDryRunResult.Status,
            matchCount: Int64,
            customPatternVersion: Swift.String? = nil,
            reason: Swift.String? = nil
        ) {
            self.id = id
            self.name = name
            self.status = status
            self.matchCount = matchCount
            self.customPatternVersion = customPatternVersion
            self.reason = reason
        }
    }
}

extension GitHub.SecretScanningCustomPatternDryRunResult.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "in_progress": .inProgress
            case "completed": .completed
            case "failed": .failed
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .pending: "pending"
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension GitHub.SecretScanningCustomPatternDryRunResult {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case completed
        case failed
        case cancelled
        case other(Swift.String)
    }
}
