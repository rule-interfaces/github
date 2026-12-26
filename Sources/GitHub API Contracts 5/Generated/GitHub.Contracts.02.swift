public import Coder
public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CheckRuns: CheckRuns.Interface, Sendable {
        public protocol Interface {
            var annotations: GitHubContracts5.Repos.CheckRuns.Annotations { get }
            func create(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts5.Repos.CheckRuns.Request.Create) async throws(GitHub.Failure) -> GitHub.CheckRun
            func get(owner: Swift.String, repo: Swift.String, checkRunId: Int64) async throws(GitHub.Failure) -> GitHub.CheckRun
            func update(owner: Swift.String, repo: Swift.String, checkRunId: Int64, _ request: GitHubContracts5.Repos.CheckRuns.Request.Update) async throws(GitHub.Failure) -> GitHub.CheckRun
            func rerequest(owner: Swift.String, repo: Swift.String, checkRunId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts5.Repos.CheckRuns: HTTP.Interface {}

extension GitHubContracts5.Repos.CheckRuns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "check-runs"
        HTTP.Body.json(GitHubContracts5.Repos.CheckRuns.Request.Create.self)
    }
}

extension GitHubContracts5.Repos.CheckRuns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "check-runs"
        \.checkRunId
    }
}

extension GitHubContracts5.Repos.CheckRuns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "check-runs"
        \.checkRunId
        HTTP.Body.json(GitHubContracts5.Repos.CheckRuns.Request.Update.self)
    }
}

extension GitHubContracts5.Repos.CheckRuns.Rerequest: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "check-runs"
        \.checkRunId
        "rerequest"
    }
}

extension GitHubContracts5.Repos.CheckRuns {
    public enum Request {}
}

extension GitHubContracts5.Repos.CheckRuns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var headSha: Swift.String
        public var detailsUrl: Swift.String?
        public var externalId: Swift.String?
        public var status: GitHubContracts5.Repos.CheckRuns.Request.Create.Status?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var conclusion: GitHubContracts5.Repos.CheckRuns.Request.Create.Conclusion?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var output: GitHubContracts5.Repos.CheckRuns.Request.Create.Output?
        public var actions: [GitHubContracts5.Repos.CheckRuns.Request.Create.Actions]?

        public init(
            name: Swift.String,
            headSha: Swift.String,
            detailsUrl: Swift.String? = nil,
            externalId: Swift.String? = nil,
            status: GitHubContracts5.Repos.CheckRuns.Request.Create.Status? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            conclusion: GitHubContracts5.Repos.CheckRuns.Request.Create.Conclusion? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            output: GitHubContracts5.Repos.CheckRuns.Request.Create.Output? = nil,
            actions: [GitHubContracts5.Repos.CheckRuns.Request.Create.Actions]? = nil
        ) {
            self.name = name
            self.headSha = headSha
            self.detailsUrl = detailsUrl
            self.externalId = externalId
            self.status = status
            self.startedAt = startedAt
            self.conclusion = conclusion
            self.completedAt = completedAt
            self.output = output
            self.actions = actions
        }
    }
}

extension GitHubContracts5.Repos.CheckRuns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var detailsUrl: Swift.String?
        public var externalId: Swift.String?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: GitHubContracts5.Repos.CheckRuns.Request.Update.Status?
        public var conclusion: GitHubContracts5.Repos.CheckRuns.Request.Update.Conclusion?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var output: GitHubContracts5.Repos.CheckRuns.Request.Update.Output?
        public var actions: [GitHubContracts5.Repos.CheckRuns.Request.Update.Actions]?

        public init(
            name: Swift.String? = nil,
            detailsUrl: Swift.String? = nil,
            externalId: Swift.String? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: GitHubContracts5.Repos.CheckRuns.Request.Update.Status? = nil,
            conclusion: GitHubContracts5.Repos.CheckRuns.Request.Update.Conclusion? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            output: GitHubContracts5.Repos.CheckRuns.Request.Update.Output? = nil,
            actions: [GitHubContracts5.Repos.CheckRuns.Request.Update.Actions]? = nil
        ) {
            self.name = name
            self.detailsUrl = detailsUrl
            self.externalId = externalId
            self.startedAt = startedAt
            self.status = status
            self.conclusion = conclusion
            self.completedAt = completedAt
            self.output = output
            self.actions = actions
        }
    }
}

extension GitHubContracts5.Repos.CheckRuns.Request.Create.Status {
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

extension GitHubContracts5.Repos.CheckRuns.Request.Create.Conclusion {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "action_required": .actionRequired
            case "cancelled": .cancelled
            case "failure": .failure
            case "neutral": .neutral
            case "success": .success
            case "skipped": .skipped
            case "stale": .stale
            case "timed_out": .timedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .actionRequired: "action_required"
        case .cancelled: "cancelled"
        case .failure: "failure"
        case .neutral: "neutral"
        case .success: "success"
        case .skipped: "skipped"
        case .stale: "stale"
        case .timedOut: "timed_out"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.CheckRuns.Request.Create.Output.Annotations.AnnotationLevel {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "notice": .notice
            case "warning": .warning
            case "failure": .failure
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .notice: "notice"
        case .warning: "warning"
        case .failure: "failure"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.CheckRuns.Request.Create.Output.Annotations {
    public enum AnnotationLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notice
        case warning
        case failure
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.CheckRuns.Request.Create.Output {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Annotations: Hashable, Sendable, JSON.Coded {
        public var path: Swift.String
        public var startLine: Int64
        public var endLine: Int64
        public var annotationLevel: GitHubContracts5.Repos.CheckRuns.Request.Create.Output.Annotations.AnnotationLevel
        public var message: Swift.String
        public var startColumn: Int64?
        public var endColumn: Int64?
        public var title: Swift.String?
        public var rawDetails: Swift.String?

        public init(
            path: Swift.String,
            startLine: Int64,
            endLine: Int64,
            annotationLevel: GitHubContracts5.Repos.CheckRuns.Request.Create.Output.Annotations.AnnotationLevel,
            message: Swift.String,
            startColumn: Int64? = nil,
            endColumn: Int64? = nil,
            title: Swift.String? = nil,
            rawDetails: Swift.String? = nil
        ) {
            self.path = path
            self.startLine = startLine
            self.endLine = endLine
            self.annotationLevel = annotationLevel
            self.message = message
            self.startColumn = startColumn
            self.endColumn = endColumn
            self.title = title
            self.rawDetails = rawDetails
        }
    }
}

extension GitHubContracts5.Repos.CheckRuns.Request.Create.Output {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Images: Hashable, Sendable, JSON.Coded {
        public var alt: Swift.String
        public var imageUrl: Swift.String
        public var caption: Swift.String?

        public init(alt: Swift.String, imageUrl: Swift.String, caption: Swift.String? = nil) {
            self.alt = alt
            self.imageUrl = imageUrl
            self.caption = caption
        }
    }
}

extension GitHubContracts5.Repos.CheckRuns.Request.Create {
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

extension GitHubContracts5.Repos.CheckRuns.Request.Create {
    public enum Conclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actionRequired
        case cancelled
        case failure
        case neutral
        case success
        case skipped
        case stale
        case timedOut
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.CheckRuns.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        public var title: Swift.String
        public var summary: Swift.String
        public var text: Swift.String?
        public var annotations: [GitHubContracts5.Repos.CheckRuns.Request.Create.Output.Annotations]?
        public var images: [GitHubContracts5.Repos.CheckRuns.Request.Create.Output.Images]?

        public init(
            title: Swift.String,
            summary: Swift.String,
            text: Swift.String? = nil,
            annotations: [GitHubContracts5.Repos.CheckRuns.Request.Create.Output.Annotations]? = nil,
            images: [GitHubContracts5.Repos.CheckRuns.Request.Create.Output.Images]? = nil
        ) {
            self.title = title
            self.summary = summary
            self.text = text
            self.annotations = annotations
            self.images = images
        }
    }
}

extension GitHubContracts5.Repos.CheckRuns.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        public var label: Swift.String
        public var description: Swift.String
        public var identifier: Swift.String

        public init(label: Swift.String, description: Swift.String, identifier: Swift.String) {
            self.label = label
            self.description = description
            self.identifier = identifier
        }
    }
}

extension GitHubContracts5.Repos.CheckRuns.Request.Update.Status {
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

extension GitHubContracts5.Repos.CheckRuns.Request.Update.Conclusion {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "action_required": .actionRequired
            case "cancelled": .cancelled
            case "failure": .failure
            case "neutral": .neutral
            case "success": .success
            case "skipped": .skipped
            case "stale": .stale
            case "timed_out": .timedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .actionRequired: "action_required"
        case .cancelled: "cancelled"
        case .failure: "failure"
        case .neutral: "neutral"
        case .success: "success"
        case .skipped: "skipped"
        case .stale: "stale"
        case .timedOut: "timed_out"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.CheckRuns.Request.Update.Output.Annotations.AnnotationLevel {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "notice": .notice
            case "warning": .warning
            case "failure": .failure
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .notice: "notice"
        case .warning: "warning"
        case .failure: "failure"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.CheckRuns.Request.Update.Output.Annotations {
    public enum AnnotationLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notice
        case warning
        case failure
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.CheckRuns.Request.Update.Output {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Annotations: Hashable, Sendable, JSON.Coded {
        public var path: Swift.String
        public var startLine: Int64
        public var endLine: Int64
        public var annotationLevel: GitHubContracts5.Repos.CheckRuns.Request.Update.Output.Annotations.AnnotationLevel
        public var message: Swift.String
        public var startColumn: Int64?
        public var endColumn: Int64?
        public var title: Swift.String?
        public var rawDetails: Swift.String?

        public init(
            path: Swift.String,
            startLine: Int64,
            endLine: Int64,
            annotationLevel: GitHubContracts5.Repos.CheckRuns.Request.Update.Output.Annotations.AnnotationLevel,
            message: Swift.String,
            startColumn: Int64? = nil,
            endColumn: Int64? = nil,
            title: Swift.String? = nil,
            rawDetails: Swift.String? = nil
        ) {
            self.path = path
            self.startLine = startLine
            self.endLine = endLine
            self.annotationLevel = annotationLevel
            self.message = message
            self.startColumn = startColumn
            self.endColumn = endColumn
            self.title = title
            self.rawDetails = rawDetails
        }
    }
}

extension GitHubContracts5.Repos.CheckRuns.Request.Update.Output {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Images: Hashable, Sendable, JSON.Coded {
        public var alt: Swift.String
        public var imageUrl: Swift.String
        public var caption: Swift.String?

        public init(alt: Swift.String, imageUrl: Swift.String, caption: Swift.String? = nil) {
            self.alt = alt
            self.imageUrl = imageUrl
            self.caption = caption
        }
    }
}

extension GitHubContracts5.Repos.CheckRuns.Request.Update {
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

extension GitHubContracts5.Repos.CheckRuns.Request.Update {
    public enum Conclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actionRequired
        case cancelled
        case failure
        case neutral
        case success
        case skipped
        case stale
        case timedOut
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.CheckRuns.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        public var summary: Swift.String
        public var title: Swift.String?
        public var text: Swift.String?
        public var annotations: [GitHubContracts5.Repos.CheckRuns.Request.Update.Output.Annotations]?
        public var images: [GitHubContracts5.Repos.CheckRuns.Request.Update.Output.Images]?

        public init(
            summary: Swift.String,
            title: Swift.String? = nil,
            text: Swift.String? = nil,
            annotations: [GitHubContracts5.Repos.CheckRuns.Request.Update.Output.Annotations]? = nil,
            images: [GitHubContracts5.Repos.CheckRuns.Request.Update.Output.Images]? = nil
        ) {
            self.summary = summary
            self.title = title
            self.text = text
            self.annotations = annotations
            self.images = images
        }
    }
}

extension GitHubContracts5.Repos.CheckRuns.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        public var label: Swift.String
        public var description: Swift.String
        public var identifier: Swift.String

        public init(label: Swift.String, description: Swift.String, identifier: Swift.String) {
            self.label = label
            self.description = description
            self.identifier = identifier
        }
    }
}
