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

extension GitHubContracts8.Agents.Repos.Automations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            func get(
                owner: Swift.String,
                repo: Swift.String,
                automationId: Swift.String,
                _ query: GitHubContracts8.Agents.Repos.Automations.Tasks.Request.GetQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.GetHeaders, GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                automationId: Swift.String,
                _ request: GitHubContracts8.Agents.Repos.Automations.Tasks.Request.Create
            ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Create
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks: HTTP.Interface {}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/repos"
        \.owner
        \.repo
        "automations"
        \.automationId
        "tasks"
        HTTP.Query.form(GitHubContracts8.Agents.Repos.Automations.Tasks.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.GetHeaders>,
                HTTP.Reply.JSON<GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.GetHeaders.self),
                HTTP.Reply.JSON(GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.coder)
            ),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agents/repos"
        \.owner
        \.repo
        "automations"
        \.automationId
        "tasks"
        HTTP.Body.json(GitHubContracts8.Agents.Repos.Automations.Tasks.Request.Create.self)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks {
    public enum Request {}
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var sort: GitHubContracts8.Agents.Repos.Automations.Tasks.Request.GetQuery.Sort?
        public var direction: GitHubContracts8.Agents.Repos.Automations.Tasks.Request.GetQuery.Direction?
        public var state: Swift.String?
        public var isArchived: Bool?

        public init(
            perPage: Int64? = nil,
            page: Int64? = nil,
            sort: GitHubContracts8.Agents.Repos.Automations.Tasks.Request.GetQuery.Sort? = nil,
            direction: GitHubContracts8.Agents.Repos.Automations.Tasks.Request.GetQuery.Direction? = nil,
            state: Swift.String? = nil,
            isArchived: Bool? = nil
        ) {
            self.perPage = perPage
            self.page = page
            self.sort = sort
            self.direction = direction
            self.state = state
            self.isArchived = isArchived
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let event: GitHubContracts8.Agents.Repos.Automations.Tasks.Request.Create.Event
        public var context: Swift.String?

        public init(context: Swift.String? = nil) {
            self.context = context
            self.event = .manual
        }

        private init(event: GitHubContracts8.Agents.Repos.Automations.Tasks.Request.Create.Event, context: Swift.String?) {
            self.event = event
            self.context = context
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks {
    public enum Reply {}
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var tasks: [GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks]

        public init(tasks: [GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks]) {
            self.tasks = tasks
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var taskId: Swift.String
        public var automationId: Swift.String
        public let event: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Create.Event

        public init(taskId: Swift.String, automationId: Swift.String) {
            self.taskId = taskId
            self.automationId = automationId
            self.event = .manual
        }

        private init(taskId: Swift.String, automationId: Swift.String, event: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Create.Event) {
            self.taskId = taskId
            self.automationId = automationId
            self.event = event
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Request.GetQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Request.GetQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Request.GetQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case updatedAt = "updated_at"
        case createdAt = "created_at"
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Request.GetQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.GetHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.CreatorType {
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

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.State {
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

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.Provider {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.TypeValue {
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

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.Data {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["head_ref", "base_ref"]) {
                    return .headRef(try GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.Data.HeadRef.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["id"]) { return .id(try GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.Data.Id.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .id(let value): try GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.Data.Id.coder.json(value)
                case .headRef(let value): try GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.Data.HeadRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.Data {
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

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.Data {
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

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts {
    public enum Provider: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pull
        case branch
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case id(GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.Data.Id)
        indirect case headRef(GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.Data.HeadRef)
        case other(JSON)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clients: Hashable, Sendable, JSON.Coded {
        public var integrationId: Swift.String
        public var slug: Swift.String
        public var creator: Bool

        public init(integrationId: Swift.String, slug: Swift.String, creator: Bool) {
            self.integrationId = integrationId
            self.slug = slug
            self.creator = creator
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks {
    public enum CreatorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserCollaborators: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repository: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks {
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

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Artifacts: Hashable, Sendable, JSON.Coded {
        public let provider: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.Provider
        public var type: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.TypeValue
        public var data: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.Data

        public init(type: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.TypeValue, data: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.Data) {
            self.type = type
            self.data = data
            self.provider = .github
        }

        private init(
            provider: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.Provider,
            type: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.TypeValue,
            data: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts.Data
        ) {
            self.provider = provider
            self.type = type
            self.data = data
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAgent: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String?

        public init(id: Swift.String? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tasks: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var state: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: Swift.String?
        public var htmlUrl: Swift.String?
        public var name: Swift.String?
        public var clients: [GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Clients]?
        public var creator: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Creator?
        public var creatorType: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.CreatorType?
        public var userCollaborators: [GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.UserCollaborators]?
        public var owner: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Owner?
        public var repository: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Repository?
        public var sessionCount: Int32?
        public var artifacts: [GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts]?
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customAgent: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.CustomAgent?

        public init(
            id: Swift.String,
            state: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: Swift.String? = nil,
            htmlUrl: Swift.String? = nil,
            name: Swift.String? = nil,
            clients: [GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Clients]? = nil,
            creator: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Creator? = nil,
            creatorType: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.CreatorType? = nil,
            userCollaborators: [GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.UserCollaborators]? = nil,
            owner: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Owner? = nil,
            repository: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Repository? = nil,
            sessionCount: Int32? = nil,
            artifacts: [GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.Artifacts]? = nil,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customAgent: GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get.Tasks.CustomAgent? = nil
        ) {
            self.id = id
            self.state = state
            self.createdAt = createdAt
            self.url = url
            self.htmlUrl = htmlUrl
            self.name = name
            self.clients = clients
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

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Request.Create.Event {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Request.Create {
    public enum Event: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case manual
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Create.Event {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Create {
    public enum Event: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case manual
    }
}
