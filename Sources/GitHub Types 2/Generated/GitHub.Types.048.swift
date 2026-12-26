public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningCustomPatternBulkDryRunStatus: Hashable, Sendable, JSON.Coded {
        public var dryRunId: Int64
        public var status: GitHub.SecretScanningCustomPatternBulkDryRunStatus.Status
        public var totalRepos: Int64
        public var patterns: [GitHub.SecretScanningCustomPatternDryRunResult]
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            dryRunId: Int64,
            status: GitHub.SecretScanningCustomPatternBulkDryRunStatus.Status,
            totalRepos: Int64,
            patterns: [GitHub.SecretScanningCustomPatternDryRunResult],
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.dryRunId = dryRunId
            self.status = status
            self.totalRepos = totalRepos
            self.patterns = patterns
            self.startedAt = startedAt
            self.finishedAt = finishedAt
        }
    }
}

extension GitHub.SecretScanningCustomPatternBulkDryRunStatus.Status {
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

extension GitHub.SecretScanningCustomPatternBulkDryRunStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case completed
        case failed
        case cancelled
        case other(Swift.String)
    }
}
