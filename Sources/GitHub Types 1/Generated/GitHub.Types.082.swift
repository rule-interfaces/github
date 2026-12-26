public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Job: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var runId: Int64
        public var runUrl: Swift.String
        public var nodeId: Swift.String
        public var headSha: Swift.String
        public var url: Swift.String
        public var status: GitHub.Job.Status
        public var name: Swift.String
        public var checkRunUrl: Swift.String
        public var labels: [Swift.String]
        public var runAttempt: Int64?
        public var htmlUrl: Swift.String?
        public var conclusion: GitHub.Job.Conclusion?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var steps: [GitHub.Job.Steps]?
        public var runnerId: Int64?
        public var runnerName: Swift.String?
        public var runnerGroupId: Int64?
        public var runnerGroupName: Swift.String?
        public var workflowName: Swift.String?
        public var headBranch: Swift.String?

        public init(
            id: Int64,
            runId: Int64,
            runUrl: Swift.String,
            nodeId: Swift.String,
            headSha: Swift.String,
            url: Swift.String,
            status: GitHub.Job.Status,
            name: Swift.String,
            checkRunUrl: Swift.String,
            labels: [Swift.String],
            runAttempt: Int64? = nil,
            htmlUrl: Swift.String? = nil,
            conclusion: GitHub.Job.Conclusion? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            steps: [GitHub.Job.Steps]? = nil,
            runnerId: Int64? = nil,
            runnerName: Swift.String? = nil,
            runnerGroupId: Int64? = nil,
            runnerGroupName: Swift.String? = nil,
            workflowName: Swift.String? = nil,
            headBranch: Swift.String? = nil
        ) {
            self.id = id
            self.runId = runId
            self.runUrl = runUrl
            self.nodeId = nodeId
            self.headSha = headSha
            self.url = url
            self.status = status
            self.name = name
            self.checkRunUrl = checkRunUrl
            self.labels = labels
            self.runAttempt = runAttempt
            self.htmlUrl = htmlUrl
            self.conclusion = conclusion
            self.createdAt = createdAt
            self.startedAt = startedAt
            self.completedAt = completedAt
            self.steps = steps
            self.runnerId = runnerId
            self.runnerName = runnerName
            self.runnerGroupId = runnerGroupId
            self.runnerGroupName = runnerGroupName
            self.workflowName = workflowName
            self.headBranch = headBranch
        }
    }
}

extension GitHub.Job.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "in_progress": .inProgress
            case "completed": .completed
            case "waiting": .waiting
            case "requested": .requested
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .queued: "queued"
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .waiting: "waiting"
        case .requested: "requested"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension GitHub.Job.Conclusion {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "success": .success
            case "failure": .failure
            case "neutral": .neutral
            case "cancelled": .cancelled
            case "skipped": .skipped
            case "timed_out": .timedOut
            case "action_required": .actionRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .success: "success"
        case .failure: "failure"
        case .neutral: "neutral"
        case .cancelled: "cancelled"
        case .skipped: "skipped"
        case .timedOut: "timed_out"
        case .actionRequired: "action_required"
        case .other(let value): value
        }
    }
}

extension GitHub.Job.Steps.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "in_progress": .inProgress
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .queued: "queued"
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension GitHub.Job.Steps {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case inProgress
        case completed
        case other(Swift.String)
    }
}

extension GitHub.Job {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case inProgress
        case completed
        case waiting
        case requested
        case pending
        case other(Swift.String)
    }
}

extension GitHub.Job {
    public enum Conclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case neutral
        case cancelled
        case skipped
        case timedOut
        case actionRequired
        case other(Swift.String)
    }
}

extension GitHub.Job {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Steps: Hashable, Sendable, JSON.Coded {
        public var status: GitHub.Job.Steps.Status
        public var name: Swift.String
        public var number: Int64
        public var conclusion: Swift.String?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            status: GitHub.Job.Steps.Status,
            name: Swift.String,
            number: Int64,
            conclusion: Swift.String? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.status = status
            self.name = name
            self.number = number
            self.conclusion = conclusion
            self.startedAt = startedAt
            self.completedAt = completedAt
        }
    }
}
