public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckRun: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var headSha: Swift.String
        public var nodeId: Swift.String
        public var url: Swift.String
        public var status: GitHub.CheckRun.Status
        public var output: GitHub.CheckRun.Output
        public var name: Swift.String
        public var pullRequests: [GitHub.PullRequestMinimal]
        public var externalId: Swift.String?
        public var htmlUrl: Swift.String?
        public var detailsUrl: Swift.String?
        public var conclusion: GitHub.CheckRun.Conclusion?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var checkSuite: GitHub.CheckRun.CheckSuite?
        public var app: GitHub.NullableIntegration?
        public var deployment: GitHub.DeploymentSimple?

        public init(
            id: Int64,
            headSha: Swift.String,
            nodeId: Swift.String,
            url: Swift.String,
            status: GitHub.CheckRun.Status,
            output: GitHub.CheckRun.Output,
            name: Swift.String,
            pullRequests: [GitHub.PullRequestMinimal],
            externalId: Swift.String? = nil,
            htmlUrl: Swift.String? = nil,
            detailsUrl: Swift.String? = nil,
            conclusion: GitHub.CheckRun.Conclusion? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            checkSuite: GitHub.CheckRun.CheckSuite? = nil,
            app: GitHub.NullableIntegration? = nil,
            deployment: GitHub.DeploymentSimple? = nil
        ) {
            self.id = id
            self.headSha = headSha
            self.nodeId = nodeId
            self.url = url
            self.status = status
            self.output = output
            self.name = name
            self.pullRequests = pullRequests
            self.externalId = externalId
            self.htmlUrl = htmlUrl
            self.detailsUrl = detailsUrl
            self.conclusion = conclusion
            self.startedAt = startedAt
            self.completedAt = completedAt
            self.checkSuite = checkSuite
            self.app = app
            self.deployment = deployment
        }
    }
}

extension GitHub.CheckRun.Status {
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

extension GitHub.CheckRun.Conclusion {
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
        case .stale: "stale"
        case .other(let value): value
        }
    }
}

extension GitHub.CheckRun {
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

extension GitHub.CheckRun {
    public enum Conclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case neutral
        case cancelled
        case skipped
        case timedOut
        case actionRequired
        case stale
        case other(Swift.String)
    }
}

extension GitHub.CheckRun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        public var annotationsCount: Int64
        public var annotationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var title: Swift.String?
        public var summary: Swift.String?
        public var text: Swift.String?

        public init(annotationsCount: Int64, annotationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, title: Swift.String? = nil, summary: Swift.String? = nil, text: Swift.String? = nil) {
            self.annotationsCount = annotationsCount
            self.annotationsUrl = annotationsUrl
            self.title = title
            self.summary = summary
            self.text = text
        }
    }
}

extension GitHub.CheckRun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckSuite: Hashable, Sendable, JSON.Coded {
        public var id: Int64

        public init(id: Int64) {
            self.id = id
        }
    }
}
