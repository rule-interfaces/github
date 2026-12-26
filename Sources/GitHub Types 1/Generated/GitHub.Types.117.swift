public import Coder
public import GitHub
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependabotUpdateJob: Hashable, Sendable, JSON.Coded {
        public var jobId: Int64
        public var updateConfigId: Int64
        public var status: GitHub.DependabotUpdateJob.Status
        public var trigger: GitHub.DependabotUpdateJob.Trigger
        public var directories: [Swift.String]
        public var targetBranch: Swift.String
        public var pullRequests: [Int64]
        public var errors: [GitHub.DependabotUpdateJob.Errors]
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var packageEcosystem: Swift.String?
        public var multiEcosystemGroup: Swift.String?

        public init(
            jobId: Int64,
            updateConfigId: Int64,
            status: GitHub.DependabotUpdateJob.Status,
            trigger: GitHub.DependabotUpdateJob.Trigger,
            directories: [Swift.String],
            targetBranch: Swift.String,
            pullRequests: [Int64],
            errors: [GitHub.DependabotUpdateJob.Errors],
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            packageEcosystem: Swift.String? = nil,
            multiEcosystemGroup: Swift.String? = nil
        ) {
            self.jobId = jobId
            self.updateConfigId = updateConfigId
            self.status = status
            self.trigger = trigger
            self.directories = directories
            self.targetBranch = targetBranch
            self.pullRequests = pullRequests
            self.errors = errors
            self.htmlUrl = htmlUrl
            self.finishedAt = finishedAt
            self.packageEcosystem = packageEcosystem
            self.multiEcosystemGroup = multiEcosystemGroup
        }
    }
}

extension GitHub.DependabotUpdateJob.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "in_progress": .inProgress
            case "completed": .completed
            case "completed_with_errors": .completedWithErrors
            case "failed": .failed
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .queued: "queued"
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .completedWithErrors: "completed_with_errors"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension GitHub.DependabotUpdateJob.Trigger {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "api": .api
            case "schedule": .schedule
            case "button": .button
            case "config_change": .configChange
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .api: "api"
        case .schedule: "schedule"
        case .button: "button"
        case .configChange: "config_change"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension GitHub.DependabotUpdateJob {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case inProgress
        case completed
        case completedWithErrors
        case failed
        case cancelled
        case other(Swift.String)
    }
}

extension GitHub.DependabotUpdateJob {
    public enum Trigger: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case schedule
        case button
        case configChange
        case unknown
        case other(Swift.String)
    }
}

extension GitHub.DependabotUpdateJob {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var type: Swift.String
        public var message: Swift.String

        public init(type: Swift.String, message: Swift.String) {
            self.type = type
            self.message = message
        }
    }
}
