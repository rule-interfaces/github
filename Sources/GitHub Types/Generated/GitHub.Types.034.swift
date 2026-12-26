public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckSuite: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var headSha: Swift.String
        public var repository: GitHub.MinimalRepository
        public var headCommit: GitHub.SimpleCommit
        public var latestCheckRunsCount: Int64
        public var checkRunsUrl: Swift.String
        public var headBranch: Swift.String?
        public var status: GitHub.CheckSuite.Status?
        public var conclusion: GitHub.CheckSuite.Conclusion?
        public var url: Swift.String?
        public var before: Swift.String?
        public var after: Swift.String?
        public var pullRequests: [GitHub.PullRequestMinimal]?
        public var app: GitHub.NullableIntegration?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var rerequestable: Bool?
        public var runsRerequestable: Bool?

        public init(
            id: Int64,
            nodeId: Swift.String,
            headSha: Swift.String,
            repository: GitHub.MinimalRepository,
            headCommit: GitHub.SimpleCommit,
            latestCheckRunsCount: Int64,
            checkRunsUrl: Swift.String,
            headBranch: Swift.String? = nil,
            status: GitHub.CheckSuite.Status? = nil,
            conclusion: GitHub.CheckSuite.Conclusion? = nil,
            url: Swift.String? = nil,
            before: Swift.String? = nil,
            after: Swift.String? = nil,
            pullRequests: [GitHub.PullRequestMinimal]? = nil,
            app: GitHub.NullableIntegration? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            rerequestable: Bool? = nil,
            runsRerequestable: Bool? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.headSha = headSha
            self.repository = repository
            self.headCommit = headCommit
            self.latestCheckRunsCount = latestCheckRunsCount
            self.checkRunsUrl = checkRunsUrl
            self.headBranch = headBranch
            self.status = status
            self.conclusion = conclusion
            self.url = url
            self.before = before
            self.after = after
            self.pullRequests = pullRequests
            self.app = app
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.rerequestable = rerequestable
            self.runsRerequestable = runsRerequestable
        }
    }
}

extension GitHub.CheckSuite.Status {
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

extension GitHub.CheckSuite.Conclusion {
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
            case "startup_failure": .startupFailure
            case "stale": .stale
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
        case .startupFailure: "startup_failure"
        case .stale: "stale"
        case .other(let value): value
        }
    }
}

extension GitHub.CheckSuite {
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

extension GitHub.CheckSuite {
    public enum Conclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case neutral
        case cancelled
        case skipped
        case timedOut
        case actionRequired
        case startupFailure
        case stale
        case other(Swift.String)
    }
}
