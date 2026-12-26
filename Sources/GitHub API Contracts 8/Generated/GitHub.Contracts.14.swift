public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHubContracts8.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: GitHubContracts8.Agents.Tasks.Request.GetQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.Agents.Tasks.Reply.GetQueryHeaders, GitHubContracts8.Agents.Tasks.Reply.GetQuery>
            func get(taskId: Swift.String) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Tasks.Reply.GetTaskId
        }
    }
}

extension GitHubContracts8.Agents.Tasks: HTTP.Interface {}

extension GitHubContracts8.Agents.Tasks.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/tasks"
        HTTP.Query.form(GitHubContracts8.Agents.Tasks.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts8.Agents.Tasks.Reply.GetQueryHeaders>, HTTP.Reply.JSON<GitHubContracts8.Agents.Tasks.Reply.GetQuery.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts8.Agents.Tasks.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(GitHubContracts8.Agents.Tasks.Reply.GetQuery.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts8.Agents.Tasks.GetTaskId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/tasks"
        \.taskId
    }
}

extension GitHubContracts8.Agents.Tasks {
    public enum Request {}
}

extension GitHubContracts8.Agents.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var sort: GitHubContracts8.Agents.Tasks.Request.GetQuery.Sort?
        public var direction: GitHubContracts8.Agents.Tasks.Request.GetQuery.Direction?
        public var state: Swift.String?
        public var isArchived: Bool?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            perPage: Int64? = nil,
            page: Int64? = nil,
            sort: GitHubContracts8.Agents.Tasks.Request.GetQuery.Sort? = nil,
            direction: GitHubContracts8.Agents.Tasks.Request.GetQuery.Direction? = nil,
            state: Swift.String? = nil,
            isArchived: Bool? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.perPage = perPage
            self.page = page
            self.sort = sort
            self.direction = direction
            self.state = state
            self.isArchived = isArchived
            self.since = since
        }
    }
}

extension GitHubContracts8.Agents.Tasks {
    public enum Reply {}
}

extension GitHubContracts8.Agents.Tasks.Reply {
    public struct GetQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var tasks: [GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks]
        public var totalActiveCount: Int32?
        public var totalArchivedCount: Int32?

        public init(tasks: [GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks], totalActiveCount: Int32? = nil, totalArchivedCount: Int32? = nil) {
            self.tasks = tasks
            self.totalActiveCount = totalActiveCount
            self.totalArchivedCount = totalArchivedCount
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTaskId: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var state: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: Swift.String?
        public var htmlUrl: Swift.String?
        public var name: Swift.String?
        public var creator: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Creator?
        public var creatorType: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.CreatorType?
        public var userCollaborators: [GitHubContracts8.Agents.Tasks.Reply.GetTaskId.UserCollaborators]?
        public var owner: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Owner?
        public var repository: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Repository?
        public var sessionCount: Int32?
        public var artifacts: [GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts]?
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customAgent: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.CustomAgent?
        public var sessions: [GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions]?

        public init(
            id: Swift.String,
            state: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: Swift.String? = nil,
            htmlUrl: Swift.String? = nil,
            name: Swift.String? = nil,
            creator: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Creator? = nil,
            creatorType: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.CreatorType? = nil,
            userCollaborators: [GitHubContracts8.Agents.Tasks.Reply.GetTaskId.UserCollaborators]? = nil,
            owner: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Owner? = nil,
            repository: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Repository? = nil,
            sessionCount: Int32? = nil,
            artifacts: [GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts]? = nil,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customAgent: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.CustomAgent? = nil,
            sessions: [GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions]? = nil
        ) {
            self.id = id
            self.state = state
            self.createdAt = createdAt
            self.url = url
            self.htmlUrl = htmlUrl
            self.name = name
            self.creator = creator
            self.creatorType = creatorType
            self.userCollaborators = userCollaborators
            self.owner = owner
            self.repository = repository
            self.sessionCount = sessionCount
            self.artifacts = artifacts
            self.archivedAt = archivedAt
            self.updatedAt = updatedAt
            self.customAgent = customAgent
            self.sessions = sessions
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Request.GetQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Tasks.Request.GetQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Tasks.Request.GetQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case updatedAt = "updated_at"
        case createdAt = "created_at"
    }
}

extension GitHubContracts8.Agents.Tasks.Request.GetQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQueryHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.CreatorType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "user": .user
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .user: "user"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "in_progress": .inProgress
            case "completed": .completed
            case "failed": .failed
            case "idle": .idle
            case "waiting_for_user": .waitingForUser
            case "timed_out": .timedOut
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
        case .failed: "failed"
        case .idle: "idle"
        case .waitingForUser: "waiting_for_user"
        case .timedOut: "timed_out"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.Provider {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "pull": .pull
            case "branch": .branch
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .pull: "pull"
        case .branch: "branch"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.Data {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["head_ref", "base_ref"]) {
                    return .headRef(try GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.Data.HeadRef.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["id"]) { return .id(try GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.Data.Id.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .id(let value): try GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.Data.Id.coder.json(value)
                case .headRef(let value): try GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.Data.HeadRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Id: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var globalId: Swift.String?

        public init(id: Int64, globalId: Swift.String? = nil) {
            self.id = id
            self.globalId = globalId
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeadRef: Hashable, Sendable, JSON.Coded {
        public var headRef: Swift.String
        public var baseRef: Swift.String

        public init(headRef: Swift.String, baseRef: Swift.String) {
            self.headRef = headRef
            self.baseRef = baseRef
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts {
    public enum Provider: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pull
        case branch
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case id(GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.Data.Id)
        indirect case headRef(GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.Data.HeadRef)
        case other(JSON)
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks {
    public enum CreatorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserCollaborators: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repository: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case inProgress
        case completed
        case failed
        case idle
        case waitingForUser
        case timedOut
        case cancelled
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Artifacts: Hashable, Sendable, JSON.Coded {
        public let provider: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.Provider
        public var type: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.TypeValue
        public var data: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.Data

        public init(type: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.TypeValue, data: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.Data) {
            self.type = type
            self.data = data
            self.provider = .github
        }

        private init(
            provider: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.Provider,
            type: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.TypeValue,
            data: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts.Data
        ) {
            self.provider = provider
            self.type = type
            self.data = data
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAgent: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String?

        public init(id: Swift.String? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tasks: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var state: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: Swift.String?
        public var htmlUrl: Swift.String?
        public var name: Swift.String?
        public var creator: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Creator?
        public var creatorType: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.CreatorType?
        public var userCollaborators: [GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.UserCollaborators]?
        public var owner: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Owner?
        public var repository: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Repository?
        public var sessionCount: Int32?
        public var artifacts: [GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts]?
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customAgent: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.CustomAgent?

        public init(
            id: Swift.String,
            state: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: Swift.String? = nil,
            htmlUrl: Swift.String? = nil,
            name: Swift.String? = nil,
            creator: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Creator? = nil,
            creatorType: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.CreatorType? = nil,
            userCollaborators: [GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.UserCollaborators]? = nil,
            owner: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Owner? = nil,
            repository: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Repository? = nil,
            sessionCount: Int32? = nil,
            artifacts: [GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.Artifacts]? = nil,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customAgent: GitHubContracts8.Agents.Tasks.Reply.GetQuery.Tasks.CustomAgent? = nil
        ) {
            self.id = id
            self.state = state
            self.createdAt = createdAt
            self.url = url
            self.htmlUrl = htmlUrl
            self.name = name
            self.creator = creator
            self.creatorType = creatorType
            self.userCollaborators = userCollaborators
            self.owner = owner
            self.repository = repository
            self.sessionCount = sessionCount
            self.artifacts = artifacts
            self.archivedAt = archivedAt
            self.updatedAt = updatedAt
            self.customAgent = customAgent
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.CreatorType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "user": .user
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .user: "user"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "in_progress": .inProgress
            case "completed": .completed
            case "failed": .failed
            case "idle": .idle
            case "waiting_for_user": .waitingForUser
            case "timed_out": .timedOut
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
        case .failed: "failed"
        case .idle: "idle"
        case .waitingForUser: "waiting_for_user"
        case .timedOut: "timed_out"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.Provider {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "pull": .pull
            case "branch": .branch
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .pull: "pull"
        case .branch: "branch"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.Data {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["head_ref", "base_ref"]) { return .headRef(try GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.Data.HeadRef.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["id"]) { return .id(try GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.Data.Id.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .id(let value): try GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.Data.Id.coder.json(value)
                case .headRef(let value): try GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.Data.HeadRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Id: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var globalId: Swift.String?

        public init(id: Int64, globalId: Swift.String? = nil) {
            self.id = id
            self.globalId = globalId
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeadRef: Hashable, Sendable, JSON.Coded {
        public var headRef: Swift.String
        public var baseRef: Swift.String

        public init(headRef: Swift.String, baseRef: Swift.String) {
            self.headRef = headRef
            self.baseRef = baseRef
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts {
    public enum Provider: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pull
        case branch
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case id(GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.Data.Id)
        indirect case headRef(GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.Data.HeadRef)
        case other(JSON)
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "in_progress": .inProgress
            case "completed": .completed
            case "failed": .failed
            case "idle": .idle
            case "waiting_for_user": .waitingForUser
            case "timed_out": .timedOut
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
        case .failed: "failed"
        case .idle: "idle"
        case .waitingForUser: "waiting_for_user"
        case .timedOut: "timed_out"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions.Usage.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "ai_credits": .aiCredits
            case "premium_requests": .premiumRequests
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .aiCredits: "ai_credits"
        case .premiumRequests: "premium_requests"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions.Usage {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aiCredits
        case premiumRequests
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repository: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case inProgress
        case completed
        case failed
        case idle
        case waitingForUser
        case timedOut
        case cancelled
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var type: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions.Usage.TypeValue
        public var amount: Double

        public init(type: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions.Usage.TypeValue, amount: Double) {
            self.type = type
            self.amount = amount
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String?

        public init(message: Swift.String? = nil) {
            self.message = message
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId {
    public enum CreatorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserCollaborators: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repository: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case inProgress
        case completed
        case failed
        case idle
        case waitingForUser
        case timedOut
        case cancelled
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Artifacts: Hashable, Sendable, JSON.Coded {
        public let provider: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.Provider
        public var type: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.TypeValue
        public var data: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.Data

        public init(type: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.TypeValue, data: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.Data) {
            self.type = type
            self.data = data
            self.provider = .github
        }

        private init(
            provider: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.Provider,
            type: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.TypeValue,
            data: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Artifacts.Data
        ) {
            self.provider = provider
            self.type = type
            self.data = data
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAgent: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String?

        public init(id: Swift.String? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Tasks.Reply.GetTaskId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sessions: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var state: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: Swift.String?
        public var user: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions.User?
        public var owner: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions.Owner?
        public var repository: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions.Repository?
        public var taskId: Swift.String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var prompt: Swift.String?
        public var headRef: Swift.String?
        public var baseRef: Swift.String?
        public var model: Swift.String?
        public var usage: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions.Usage?
        public var error: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions.Error?

        public init(
            id: Swift.String,
            state: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: Swift.String? = nil,
            user: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions.User? = nil,
            owner: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions.Owner? = nil,
            repository: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions.Repository? = nil,
            taskId: Swift.String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            prompt: Swift.String? = nil,
            headRef: Swift.String? = nil,
            baseRef: Swift.String? = nil,
            model: Swift.String? = nil,
            usage: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions.Usage? = nil,
            error: GitHubContracts8.Agents.Tasks.Reply.GetTaskId.Sessions.Error? = nil
        ) {
            self.id = id
            self.state = state
            self.createdAt = createdAt
            self.name = name
            self.user = user
            self.owner = owner
            self.repository = repository
            self.taskId = taskId
            self.updatedAt = updatedAt
            self.completedAt = completedAt
            self.prompt = prompt
            self.headRef = headRef
            self.baseRef = baseRef
            self.model = model
            self.usage = usage
            self.error = error
        }
    }
}
