public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningCustomPatternWithDryRun: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var pattern: Swift.String
        public var slug: Swift.String
        public var state: GitHub.SecretScanningCustomPatternWithDryRun.State
        public var pushProtectionEnabled: Bool
        public var startDelimiter: Swift.String?
        public var endDelimiter: Swift.String?
        public var mustMatch: [Swift.String]?
        public var mustNotMatch: [Swift.String]?
        public var customPatternVersion: Swift.String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dryRun: GitHub.SecretScanningCustomPatternWithDryRun.DryRun?

        public init(
            id: Int64,
            name: Swift.String,
            pattern: Swift.String,
            slug: Swift.String,
            state: GitHub.SecretScanningCustomPatternWithDryRun.State,
            pushProtectionEnabled: Bool,
            startDelimiter: Swift.String? = nil,
            endDelimiter: Swift.String? = nil,
            mustMatch: [Swift.String]? = nil,
            mustNotMatch: [Swift.String]? = nil,
            customPatternVersion: Swift.String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dryRun: GitHub.SecretScanningCustomPatternWithDryRun.DryRun? = nil
        ) {
            self.id = id
            self.name = name
            self.pattern = pattern
            self.slug = slug
            self.state = state
            self.pushProtectionEnabled = pushProtectionEnabled
            self.startDelimiter = startDelimiter
            self.endDelimiter = endDelimiter
            self.mustMatch = mustMatch
            self.mustNotMatch = mustNotMatch
            self.customPatternVersion = customPatternVersion
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.dryRun = dryRun
        }
    }
}

extension GitHub.SecretScanningCustomPatternWithDryRun.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "published": .published
            case "unpublished": .unpublished
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .published: "published"
        case .unpublished: "unpublished"
        case .other(let value): value
        }
    }
}

extension GitHub.SecretScanningCustomPatternWithDryRun.DryRun.Status {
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

extension GitHub.SecretScanningCustomPatternWithDryRun.DryRun {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case completed
        case failed
        case cancelled
        case other(Swift.String)
    }
}

extension GitHub.SecretScanningCustomPatternWithDryRun {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case published
        case unpublished
        case other(Swift.String)
    }
}

extension GitHub.SecretScanningCustomPatternWithDryRun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DryRun: Hashable, Sendable, JSON.Coded {
        public var status: GitHub.SecretScanningCustomPatternWithDryRun.DryRun.Status
        public var matchCount: Int64
        public var dryRunId: Int64?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            status: GitHub.SecretScanningCustomPatternWithDryRun.DryRun.Status,
            matchCount: Int64,
            dryRunId: Int64? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.status = status
            self.matchCount = matchCount
            self.dryRunId = dryRunId
            self.startedAt = startedAt
            self.finishedAt = finishedAt
        }
    }
}
