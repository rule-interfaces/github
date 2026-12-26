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

extension GitHubContracts8.Agents.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            func get(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts8.Agents.Repos.Tasks.Request.GetOwnerRepoQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQueryHeaders, GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts8.Agents.Repos.Tasks.Request.Create
            ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Tasks.Reply.Create
            func get(owner: Swift.String, repo: Swift.String, taskId: Swift.String) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks: HTTP.Interface {}

extension GitHubContracts8.Agents.Repos.Tasks.GetOwnerRepoQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/repos"
        \.owner
        \.repo
        "tasks"
        HTTP.Query.form(GitHubContracts8.Agents.Repos.Tasks.Request.GetOwnerRepoQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQueryHeaders>,
                HTTP.Reply.JSON<GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQueryHeaders.self),
                HTTP.Reply.JSON(GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.coder)
            ),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agents/repos"
        \.owner
        \.repo
        "tasks"
        HTTP.Body.json(GitHubContracts8.Agents.Repos.Tasks.Request.Create.self)
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.GetOwnerRepoTaskId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/repos"
        \.owner
        \.repo
        "tasks"
        \.taskId
    }
}

extension GitHubContracts8.Agents.Repos.Tasks {
    public enum Request {}
}

extension GitHubContracts8.Agents.Repos.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetOwnerRepoQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var sort: GitHubContracts8.Agents.Repos.Tasks.Request.GetOwnerRepoQuery.Sort?
        public var direction: GitHubContracts8.Agents.Repos.Tasks.Request.GetOwnerRepoQuery.Direction?
        public var state: Swift.String?
        public var isArchived: Bool?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var creatorId: [Int64]?

        public init(
            perPage: Int64? = nil,
            page: Int64? = nil,
            sort: GitHubContracts8.Agents.Repos.Tasks.Request.GetOwnerRepoQuery.Sort? = nil,
            direction: GitHubContracts8.Agents.Repos.Tasks.Request.GetOwnerRepoQuery.Direction? = nil,
            state: Swift.String? = nil,
            isArchived: Bool? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creatorId: [Int64]? = nil
        ) {
            self.perPage = perPage
            self.page = page
            self.sort = sort
            self.direction = direction
            self.state = state
            self.isArchived = isArchived
            self.since = since
            self.creatorId = creatorId
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var prompt: Swift.String
        public var model: Swift.String?
        public var customAgent: Swift.String?
        public var createPullRequest: Bool?
        public var baseRef: Swift.String?
        public var headRef: Swift.String?

        public init(prompt: Swift.String, model: Swift.String? = nil, customAgent: Swift.String? = nil, createPullRequest: Bool? = nil, baseRef: Swift.String? = nil, headRef: Swift.String? = nil) {
            self.prompt = prompt
            self.model = model
            self.customAgent = customAgent
            self.createPullRequest = createPullRequest
            self.baseRef = baseRef
            self.headRef = headRef
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks {
    public enum Reply {}
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply {
    public struct GetOwnerRepoQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOwnerRepoQuery: Hashable, Sendable, JSON.Coded {
        public var tasks: [GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks]
        public var totalActiveCount: Int32?
        public var totalArchivedCount: Int32?

        public init(tasks: [GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks], totalActiveCount: Int32? = nil, totalArchivedCount: Int32? = nil) {
            self.tasks = tasks
            self.totalActiveCount = totalActiveCount
            self.totalArchivedCount = totalArchivedCount
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var state: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: Swift.String?
        public var htmlUrl: Swift.String?
        public var name: Swift.String?
        public var creator: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Creator?
        public var creatorType: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.CreatorType?
        public var userCollaborators: [GitHubContracts8.Agents.Repos.Tasks.Reply.Create.UserCollaborators]?
        public var owner: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Owner?
        public var repository: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Repository?
        public var sessionCount: Int32?
        public var artifacts: [GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts]?
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customAgent: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.CustomAgent?

        public init(
            id: Swift.String,
            state: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: Swift.String? = nil,
            htmlUrl: Swift.String? = nil,
            name: Swift.String? = nil,
            creator: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Creator? = nil,
            creatorType: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.CreatorType? = nil,
            userCollaborators: [GitHubContracts8.Agents.Repos.Tasks.Reply.Create.UserCollaborators]? = nil,
            owner: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Owner? = nil,
            repository: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Repository? = nil,
            sessionCount: Int32? = nil,
            artifacts: [GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts]? = nil,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customAgent: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.CustomAgent? = nil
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOwnerRepoTaskId: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var state: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: Swift.String?
        public var htmlUrl: Swift.String?
        public var name: Swift.String?
        public var creator: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Creator?
        public var creatorType: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.CreatorType?
        public var userCollaborators: [GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.UserCollaborators]?
        public var owner: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Owner?
        public var repository: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Repository?
        public var sessionCount: Int32?
        public var artifacts: [GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts]?
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customAgent: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.CustomAgent?
        public var sessions: [GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions]?

        public init(
            id: Swift.String,
            state: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: Swift.String? = nil,
            htmlUrl: Swift.String? = nil,
            name: Swift.String? = nil,
            creator: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Creator? = nil,
            creatorType: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.CreatorType? = nil,
            userCollaborators: [GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.UserCollaborators]? = nil,
            owner: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Owner? = nil,
            repository: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Repository? = nil,
            sessionCount: Int32? = nil,
            artifacts: [GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts]? = nil,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customAgent: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.CustomAgent? = nil,
            sessions: [GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions]? = nil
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

extension GitHubContracts8.Agents.Repos.Tasks.Request.GetOwnerRepoQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Repos.Tasks.Request.GetOwnerRepoQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Repos.Tasks.Request.GetOwnerRepoQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case updatedAt = "updated_at"
        case createdAt = "created_at"
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Request.GetOwnerRepoQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQueryHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.CreatorType {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.State {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.Provider {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.TypeValue {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.Data {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["head_ref", "base_ref"]) {
                    return .headRef(try GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.Data.HeadRef.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["id"]) { return .id(try GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.Data.Id.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .id(let value): try GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.Data.Id.coder.json(value)
                case .headRef(let value): try GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.Data.HeadRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.Data {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.Data {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts {
    public enum Provider: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pull
        case branch
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case id(GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.Data.Id)
        indirect case headRef(GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.Data.HeadRef)
        case other(JSON)
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks {
    public enum CreatorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserCollaborators: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repository: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Artifacts: Hashable, Sendable, JSON.Coded {
        public let provider: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.Provider
        public var type: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.TypeValue
        public var data: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.Data

        public init(
            type: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.TypeValue,
            data: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.Data
        ) {
            self.type = type
            self.data = data
            self.provider = .github
        }

        private init(
            provider: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.Provider,
            type: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.TypeValue,
            data: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts.Data
        ) {
            self.provider = provider
            self.type = type
            self.data = data
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAgent: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String?

        public init(id: Swift.String? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tasks: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var state: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: Swift.String?
        public var htmlUrl: Swift.String?
        public var name: Swift.String?
        public var creator: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Creator?
        public var creatorType: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.CreatorType?
        public var userCollaborators: [GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.UserCollaborators]?
        public var owner: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Owner?
        public var repository: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Repository?
        public var sessionCount: Int32?
        public var artifacts: [GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts]?
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customAgent: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.CustomAgent?

        public init(
            id: Swift.String,
            state: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: Swift.String? = nil,
            htmlUrl: Swift.String? = nil,
            name: Swift.String? = nil,
            creator: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Creator? = nil,
            creatorType: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.CreatorType? = nil,
            userCollaborators: [GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.UserCollaborators]? = nil,
            owner: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Owner? = nil,
            repository: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Repository? = nil,
            sessionCount: Int32? = nil,
            artifacts: [GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.Artifacts]? = nil,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customAgent: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery.Tasks.CustomAgent? = nil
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.Create.CreatorType {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.Create.State {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.Provider {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.TypeValue {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.Data {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["head_ref", "base_ref"]) { return .headRef(try GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.Data.HeadRef.coder.parse(json: json)) }
                if json.isObject && GitHub.has(json, ["id"]) { return .id(try GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.Data.Id.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .id(let value): try GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.Data.Id.coder.json(value)
                case .headRef(let value): try GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.Data.HeadRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.Data {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.Data {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts {
    public enum Provider: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pull
        case branch
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case id(GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.Data.Id)
        indirect case headRef(GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.Data.HeadRef)
        case other(JSON)
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.Create {
    public enum CreatorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserCollaborators: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repository: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.Create {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Artifacts: Hashable, Sendable, JSON.Coded {
        public let provider: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.Provider
        public var type: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.TypeValue
        public var data: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.Data

        public init(type: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.TypeValue, data: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.Data) {
            self.type = type
            self.data = data
            self.provider = .github
        }

        private init(
            provider: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.Provider,
            type: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.TypeValue,
            data: GitHubContracts8.Agents.Repos.Tasks.Reply.Create.Artifacts.Data
        ) {
            self.provider = provider
            self.type = type
            self.data = data
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAgent: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String?

        public init(id: Swift.String? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.CreatorType {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.State {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.Provider {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.TypeValue {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.Data {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["head_ref", "base_ref"]) {
                    return .headRef(try GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.Data.HeadRef.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["id"]) { return .id(try GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.Data.Id.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .id(let value): try GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.Data.Id.coder.json(value)
                case .headRef(let value): try GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.Data.HeadRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.Data {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.Data {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts {
    public enum Provider: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pull
        case branch
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case id(GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.Data.Id)
        indirect case headRef(GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.Data.HeadRef)
        case other(JSON)
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions.State {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions.Usage.TypeValue {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions.Usage {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aiCredits
        case premiumRequests
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repository: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var type: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions.Usage.TypeValue
        public var amount: Double

        public init(type: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions.Usage.TypeValue, amount: Double) {
            self.type = type
            self.amount = amount
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String?

        public init(message: Swift.String? = nil) {
            self.message = message
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId {
    public enum CreatorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserCollaborators: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repository: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId {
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

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Artifacts: Hashable, Sendable, JSON.Coded {
        public let provider: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.Provider
        public var type: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.TypeValue
        public var data: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.Data

        public init(type: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.TypeValue, data: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.Data) {
            self.type = type
            self.data = data
            self.provider = .github
        }

        private init(
            provider: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.Provider,
            type: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.TypeValue,
            data: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Artifacts.Data
        ) {
            self.provider = provider
            self.type = type
            self.data = data
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAgent: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String?

        public init(id: Swift.String? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sessions: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var state: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: Swift.String?
        public var user: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions.User?
        public var owner: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions.Owner?
        public var repository: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions.Repository?
        public var taskId: Swift.String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var prompt: Swift.String?
        public var headRef: Swift.String?
        public var baseRef: Swift.String?
        public var model: Swift.String?
        public var usage: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions.Usage?
        public var error: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions.Error?

        public init(
            id: Swift.String,
            state: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: Swift.String? = nil,
            user: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions.User? = nil,
            owner: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions.Owner? = nil,
            repository: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions.Repository? = nil,
            taskId: Swift.String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            prompt: Swift.String? = nil,
            headRef: Swift.String? = nil,
            baseRef: Swift.String? = nil,
            model: Swift.String? = nil,
            usage: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions.Usage? = nil,
            error: GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId.Sessions.Error? = nil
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
