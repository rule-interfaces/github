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
    public struct Automations: Automations.Interface, Sendable {
        public protocol Interface {
            var availableTools: GitHubContracts8.Agents.Repos.Automations.AvailableTools { get }
            var availableTriggers: GitHubContracts8.Agents.Repos.Automations.AvailableTriggers { get }
            var configuration: GitHubContracts8.Agents.Repos.Automations.Configuration { get }
            var revisions: GitHubContracts8.Agents.Repos.Automations.Revisions { get }
            var tags: GitHubContracts8.Agents.Repos.Automations.Tags { get }
            var tasks: GitHubContracts8.Agents.Repos.Automations.Tasks { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts8.Agents.Repos.Automations.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.Agents.Repos.Automations.Reply.ListHeaders, GitHubContracts8.Agents.Repos.Automations.Reply.List>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts8.Agents.Repos.Automations.Request.Create
            ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.Reply.Create
            func get(
                owner: Swift.String,
                repo: Swift.String,
                automationId: Swift.String,
                _ query: GitHubContracts8.Agents.Repos.Automations.Request.GetQuery
            ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.Reply.Get
            func update(
                owner: Swift.String,
                repo: Swift.String,
                automationId: Swift.String,
                _ request: GitHubContracts8.Agents.Repos.Automations.Request.Update
            ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.Reply.Update
            func delete(owner: Swift.String, repo: Swift.String, automationId: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations: HTTP.Interface {}

extension GitHubContracts8.Agents.Repos.Automations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/repos"
        \.owner
        \.repo
        "automations"
        HTTP.Query.form(GitHubContracts8.Agents.Repos.Automations.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts8.Agents.Repos.Automations.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts8.Agents.Repos.Automations.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts8.Agents.Repos.Automations.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHubContracts8.Agents.Repos.Automations.Reply.List.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agents/repos"
        \.owner
        \.repo
        "automations"
        HTTP.Body.json(GitHubContracts8.Agents.Repos.Automations.Request.Create.self)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("agents/repos/{}/{}/automations/available-tools", "agents/repos/{}/{}/automations/available-triggers", "agents/repos/{}/{}/automations/configuration")
        "agents/repos"
        \.owner
        \.repo
        "automations"
        \.automationId
        HTTP.Query.form(GitHubContracts8.Agents.Repos.Automations.Request.GetQuery.self)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "agents/repos"
        \.owner
        \.repo
        "automations"
        \.automationId
        HTTP.Body.json(GitHubContracts8.Agents.Repos.Automations.Request.Update.self)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "agents/repos"
        \.owner
        \.repo
        "automations"
        \.automationId
    }
}

extension GitHubContracts8.Agents.Repos.Automations {
    public enum Request {}
}

extension GitHubContracts8.Agents.Repos.Automations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var type: GitHubContracts8.Agents.Repos.Automations.Request.ListQuery.TypeValue?
        public var tagId: Swift.String?
        public var isTagMembershipIncluded: Bool?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            type: GitHubContracts8.Agents.Repos.Automations.Request.ListQuery.TypeValue? = nil,
            tagId: Swift.String? = nil,
            isTagMembershipIncluded: Bool? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.type = type
            self.tagId = tagId
            self.isTagMembershipIncluded = isTagMembershipIncluded
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var prompt: Swift.String
        public var triggers: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers?
        public var model: Swift.String?
        public var reasoningEffort: GitHubContracts8.Agents.Repos.Automations.Request.Create.ReasoningEffort?
        public var tools: [Swift.String]?
        public var enabled: Bool?
        public var type: GitHubContracts8.Agents.Repos.Automations.Request.Create.TypeValue?
        public var requireActorWritePermission: Bool?
        public var continuousHistory: Bool?

        public init(
            name: Swift.String,
            prompt: Swift.String,
            triggers: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers? = nil,
            model: Swift.String? = nil,
            reasoningEffort: GitHubContracts8.Agents.Repos.Automations.Request.Create.ReasoningEffort? = nil,
            tools: [Swift.String]? = nil,
            enabled: Bool? = nil,
            type: GitHubContracts8.Agents.Repos.Automations.Request.Create.TypeValue? = nil,
            requireActorWritePermission: Bool? = nil,
            continuousHistory: Bool? = nil
        ) {
            self.name = name
            self.prompt = prompt
            self.triggers = triggers
            self.model = model
            self.reasoningEffort = reasoningEffort
            self.tools = tools
            self.enabled = enabled
            self.type = type
            self.requireActorWritePermission = requireActorWritePermission
            self.continuousHistory = continuousHistory
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var isTagMembershipIncluded: Bool?

        public init(isTagMembershipIncluded: Bool? = nil) {
            self.isTagMembershipIncluded = isTagMembershipIncluded
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var enabled: Bool?
        public var requireActorWritePermission: Bool?
        public var continuousHistory: Bool?
        public var model: Swift.String?
        public var reasoningEffort: GitHubContracts8.Agents.Repos.Automations.Request.Update.ReasoningEffort?
        public var triggers: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers?
        public var prompt: Swift.String?
        public var tools: [Swift.String]?

        public init(
            name: Swift.String? = nil,
            enabled: Bool? = nil,
            requireActorWritePermission: Bool? = nil,
            continuousHistory: Bool? = nil,
            model: Swift.String? = nil,
            reasoningEffort: GitHubContracts8.Agents.Repos.Automations.Request.Update.ReasoningEffort? = nil,
            triggers: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers? = nil,
            prompt: Swift.String? = nil,
            tools: [Swift.String]? = nil
        ) {
            self.name = name
            self.enabled = enabled
            self.requireActorWritePermission = requireActorWritePermission
            self.continuousHistory = continuousHistory
            self.model = model
            self.reasoningEffort = reasoningEffort
            self.triggers = triggers
            self.prompt = prompt
            self.tools = tools
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations {
    public enum Reply {}
}

extension GitHubContracts8.Agents.Repos.Automations.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var automations: [GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations]
        public var totalCount: Int32

        public init(automations: [GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations], totalCount: Int32) {
            self.automations = automations
            self.totalCount = totalCount
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var name: Swift.String
        public var prompt: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: GitHubContracts8.Agents.Repos.Automations.Reply.Create.CreatedBy
        public var tagIds: [Swift.String]?
        public var unavailableTagIds: [Swift.String]?
        public var tagMembershipVersion: Swift.String?
        public var enabled: Bool?
        public var type: GitHubContracts8.Agents.Repos.Automations.Reply.Create.TypeValue?
        public var requireActorWritePermission: Bool?
        public var continuousHistory: Bool?
        public var triggers: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers?
        public var tools: [Swift.String]?
        public var model: Swift.String?
        public var reasoningEffort: Swift.String?

        public init(
            id: Swift.String,
            name: Swift.String,
            prompt: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: GitHubContracts8.Agents.Repos.Automations.Reply.Create.CreatedBy,
            tagIds: [Swift.String]? = nil,
            unavailableTagIds: [Swift.String]? = nil,
            tagMembershipVersion: Swift.String? = nil,
            enabled: Bool? = nil,
            type: GitHubContracts8.Agents.Repos.Automations.Reply.Create.TypeValue? = nil,
            requireActorWritePermission: Bool? = nil,
            continuousHistory: Bool? = nil,
            triggers: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers? = nil,
            tools: [Swift.String]? = nil,
            model: Swift.String? = nil,
            reasoningEffort: Swift.String? = nil
        ) {
            self.id = id
            self.name = name
            self.prompt = prompt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.createdBy = createdBy
            self.tagIds = tagIds
            self.unavailableTagIds = unavailableTagIds
            self.tagMembershipVersion = tagMembershipVersion
            self.enabled = enabled
            self.type = type
            self.requireActorWritePermission = requireActorWritePermission
            self.continuousHistory = continuousHistory
            self.triggers = triggers
            self.tools = tools
            self.model = model
            self.reasoningEffort = reasoningEffort
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var name: Swift.String
        public var prompt: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: GitHubContracts8.Agents.Repos.Automations.Reply.Get.CreatedBy
        public var tagIds: [Swift.String]?
        public var unavailableTagIds: [Swift.String]?
        public var tagMembershipVersion: Swift.String?
        public var enabled: Bool?
        public var type: GitHubContracts8.Agents.Repos.Automations.Reply.Get.TypeValue?
        public var requireActorWritePermission: Bool?
        public var continuousHistory: Bool?
        public var triggers: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers?
        public var tools: [Swift.String]?
        public var model: Swift.String?
        public var reasoningEffort: Swift.String?

        public init(
            id: Swift.String,
            name: Swift.String,
            prompt: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: GitHubContracts8.Agents.Repos.Automations.Reply.Get.CreatedBy,
            tagIds: [Swift.String]? = nil,
            unavailableTagIds: [Swift.String]? = nil,
            tagMembershipVersion: Swift.String? = nil,
            enabled: Bool? = nil,
            type: GitHubContracts8.Agents.Repos.Automations.Reply.Get.TypeValue? = nil,
            requireActorWritePermission: Bool? = nil,
            continuousHistory: Bool? = nil,
            triggers: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers? = nil,
            tools: [Swift.String]? = nil,
            model: Swift.String? = nil,
            reasoningEffort: Swift.String? = nil
        ) {
            self.id = id
            self.name = name
            self.prompt = prompt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.createdBy = createdBy
            self.tagIds = tagIds
            self.unavailableTagIds = unavailableTagIds
            self.tagMembershipVersion = tagMembershipVersion
            self.enabled = enabled
            self.type = type
            self.requireActorWritePermission = requireActorWritePermission
            self.continuousHistory = continuousHistory
            self.triggers = triggers
            self.tools = tools
            self.model = model
            self.reasoningEffort = reasoningEffort
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var name: Swift.String
        public var prompt: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: GitHubContracts8.Agents.Repos.Automations.Reply.Update.CreatedBy
        public var tagIds: [Swift.String]?
        public var unavailableTagIds: [Swift.String]?
        public var tagMembershipVersion: Swift.String?
        public var enabled: Bool?
        public var type: GitHubContracts8.Agents.Repos.Automations.Reply.Update.TypeValue?
        public var requireActorWritePermission: Bool?
        public var continuousHistory: Bool?
        public var triggers: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers?
        public var tools: [Swift.String]?
        public var model: Swift.String?
        public var reasoningEffort: Swift.String?

        public init(
            id: Swift.String,
            name: Swift.String,
            prompt: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: GitHubContracts8.Agents.Repos.Automations.Reply.Update.CreatedBy,
            tagIds: [Swift.String]? = nil,
            unavailableTagIds: [Swift.String]? = nil,
            tagMembershipVersion: Swift.String? = nil,
            enabled: Bool? = nil,
            type: GitHubContracts8.Agents.Repos.Automations.Reply.Update.TypeValue? = nil,
            requireActorWritePermission: Bool? = nil,
            continuousHistory: Bool? = nil,
            triggers: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers? = nil,
            tools: [Swift.String]? = nil,
            model: Swift.String? = nil,
            reasoningEffort: Swift.String? = nil
        ) {
            self.id = id
            self.name = name
            self.prompt = prompt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.createdBy = createdBy
            self.tagIds = tagIds
            self.unavailableTagIds = unavailableTagIds
            self.tagMembershipVersion = tagMembershipVersion
            self.enabled = enabled
            self.type = type
            self.requireActorWritePermission = requireActorWritePermission
            self.continuousHistory = continuousHistory
            self.triggers = triggers
            self.tools = tools
            self.model = model
            self.reasoningEffort = reasoningEffort
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.ListQuery.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.ListQuery {
    public enum TypeValue: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case personal
        case shared
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "personal": .personal
            case "shared": .shared
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .personal: "personal"
        case .shared: "shared"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.Interval.Cadence {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "hourly": .hourly
            case "daily": .daily
            case "weekly": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .hourly: "hourly"
        case .daily: "daily"
        case .weekly: "weekly"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.Interval.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.Interval {
    public enum Cadence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hourly
        case daily
        case weekly
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.Interval {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueOpened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueLabeled.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueLabeled {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.WorkflowRun.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.WorkflowRun {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestOpened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestSynchronize.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestSynchronize {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestMerged.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestMerged {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueComment.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestComment.CommentTypes {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "timeline_comment": .timelineComment
            case "review_comment": .reviewComment
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .timelineComment: "timeline_comment"
        case .reviewComment: "review_comment"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestComment.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestComment {
    public enum CommentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timelineComment
        case reviewComment
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionOpened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionUpdated.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionUpdated {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionComment.CommentTypes {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "comment": .comment
            case "reply": .reply
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .comment: "comment"
        case .reply: "reply"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionComment.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionComment {
    public enum CommentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comment
        case reply
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueAssigned.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueAssigned {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestAssigned.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestAssigned {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.SubIssueAdded.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.SubIssueAdded {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReadyForReview.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReadyForReview {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestLabeled.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestLabeled {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestMergeConflict.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestMergeConflict {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewSubmitted.States {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "changes_requested": .changesRequested
            case "commented": .commented
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .approved: "approved"
        case .changesRequested: "changes_requested"
        case .commented: "commented"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewSubmitted.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewSubmitted {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case changesRequested
        case commented
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewSubmitted {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewRequested.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewRequested {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueClosed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueClosed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueReopened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueReopened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestClosed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestClosed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReopened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReopened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestConvertedToDraft.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestConvertedToDraft {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewDismissed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewDismissed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewThreadResolved.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewThreadResolved {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewThreadUnresolved.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewThreadUnresolved {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.AutomationCompleted.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.AutomationCompleted {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.AutomationFailed.Reasons {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "reported": .reported
            case "crashed": .crashed
            case "timed_out": .timedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .reported: "reported"
        case .crashed: "crashed"
        case .timedOut: "timed_out"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.AutomationFailed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.AutomationFailed {
    public enum Reasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reported
        case crashed
        case timedOut
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.AutomationFailed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.CodeScanningAlert.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.CodeScanningAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.SecretScanningAlert.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.SecretScanningAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DependabotAlert.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DependabotAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Interval: Hashable, Sendable, JSON.Coded {
        public var cadence: [GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.Interval.Cadence]
        public var hourUtc: Int64?
        public var dayOfWeek: Int64?
        public var minuteUtc: Int64?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.Interval.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            cadence: [GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.Interval.Cadence],
            hourUtc: Int64? = nil,
            dayOfWeek: Int64? = nil,
            minuteUtc: Int64? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.Interval.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.cadence = cadence
            self.hourUtc = hourUtc
            self.dayOfWeek = dayOfWeek
            self.minuteUtc = minuteUtc
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueOpened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueLabeled: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var labels: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueLabeled.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            labels: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueLabeled.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.labels = labels
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRun: Hashable, Sendable, JSON.Coded {
        public var workflows: [Swift.String]
        public var conclusions: [Swift.String]
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.WorkflowRun.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            workflows: [Swift.String],
            conclusions: [Swift.String],
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.WorkflowRun.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.workflows = workflows
            self.conclusions = conclusions
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestOpened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestSynchronize: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestSynchronize.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestSynchronize.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMerged: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestMerged.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestMerged.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueComment: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestComment: Hashable, Sendable, JSON.Coded {
        public var commentTypes: [GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestComment.CommentTypes]
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            commentTypes: [GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestComment.CommentTypes],
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.commentTypes = commentTypes
            self.query = query
            self.paths = paths
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionOpened: Hashable, Sendable, JSON.Coded {
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionUpdated: Hashable, Sendable, JSON.Coded {
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionUpdated.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionUpdated.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionComment: Hashable, Sendable, JSON.Coded {
        public var commentTypes: [GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionComment.CommentTypes]?
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            commentTypes: [GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionComment.CommentTypes]? = nil,
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.commentTypes = commentTypes
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueAssigned: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var assignees: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueAssigned.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            assignees: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueAssigned.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.assignees = assignees
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestAssigned: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var assignees: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestAssigned.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            assignees: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestAssigned.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.assignees = assignees
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubIssueAdded: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.SubIssueAdded.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.SubIssueAdded.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReadyForReview: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReadyForReview.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReadyForReview.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestLabeled: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var labels: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestLabeled.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            labels: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestLabeled.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.labels = labels
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMergeConflict: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestMergeConflict.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestMergeConflict.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewSubmitted: Hashable, Sendable, JSON.Coded {
        public var states: [GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewSubmitted.States]
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewSubmitted.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            states: [GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewSubmitted.States],
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewSubmitted.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.states = states
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewRequested: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewRequested.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewRequested.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueClosed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueClosed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueClosed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueReopened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueReopened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueReopened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestClosed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestClosed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestClosed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReopened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReopened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReopened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestConvertedToDraft: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestConvertedToDraft.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestConvertedToDraft.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewDismissed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewDismissed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewDismissed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewThreadResolved: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewThreadResolved.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewThreadResolved.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewThreadUnresolved: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewThreadUnresolved.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewThreadUnresolved.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationCompleted: Hashable, Sendable, JSON.Coded {
        public var automationIds: [Swift.String]
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.AutomationCompleted.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            automationIds: [Swift.String],
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.AutomationCompleted.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.automationIds = automationIds
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationFailed: Hashable, Sendable, JSON.Coded {
        public var automationIds: [Swift.String]
        public var reasons: [GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.AutomationFailed.Reasons]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.AutomationFailed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            automationIds: [Swift.String],
            reasons: [GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.AutomationFailed.Reasons]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.AutomationFailed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.automationIds = automationIds
            self.reasons = reasons
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.CodeScanningAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.CodeScanningAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.SecretScanningAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.SecretScanningAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependabotAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DependabotAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DependabotAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case personal
        case shared
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Triggers: Hashable, Sendable, JSON.Coded {
        public var interval: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.Interval?
        public var issueOpened: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueOpened?
        public var issueLabeled: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueLabeled?
        public var workflowRun: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.WorkflowRun?
        public var pullRequestOpened: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestOpened?
        public var pullRequestSynchronize: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestSynchronize?
        public var pullRequestMerged: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestMerged?
        public var issueComment: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueComment?
        public var pullRequestComment: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestComment?
        public var discussionOpened: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionOpened?
        public var discussionUpdated: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionUpdated?
        public var discussionComment: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionComment?
        public var issueAssigned: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueAssigned?
        public var pullRequestAssigned: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestAssigned?
        public var subIssueAdded: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.SubIssueAdded?
        public var pullRequestReadyForReview: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReadyForReview?
        public var pullRequestLabeled: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestLabeled?
        public var pullRequestMergeConflict: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestMergeConflict?
        public var pullRequestReviewSubmitted: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewSubmitted?
        public var pullRequestReviewRequested: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewRequested?
        public var issueClosed: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueClosed?
        public var issueReopened: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueReopened?
        public var pullRequestClosed: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestClosed?
        public var pullRequestReopened: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReopened?
        public var pullRequestConvertedToDraft: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestConvertedToDraft?
        public var pullRequestReviewDismissed: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewDismissed?
        public var pullRequestReviewThreadResolved: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewThreadResolved?
        public var pullRequestReviewThreadUnresolved: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewThreadUnresolved?
        public var automationCompleted: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.AutomationCompleted?
        public var automationFailed: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.AutomationFailed?
        public var codeScanningAlert: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.CodeScanningAlert?
        public var secretScanningAlert: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.SecretScanningAlert?
        public var dependabotAlert: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DependabotAlert?

        public init(
            interval: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.Interval? = nil,
            issueOpened: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueOpened? = nil,
            issueLabeled: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueLabeled? = nil,
            workflowRun: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.WorkflowRun? = nil,
            pullRequestOpened: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestOpened? = nil,
            pullRequestSynchronize: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestSynchronize? = nil,
            pullRequestMerged: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestMerged? = nil,
            issueComment: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueComment? = nil,
            pullRequestComment: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestComment? = nil,
            discussionOpened: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionOpened? = nil,
            discussionUpdated: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionUpdated? = nil,
            discussionComment: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DiscussionComment? = nil,
            issueAssigned: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueAssigned? = nil,
            pullRequestAssigned: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestAssigned? = nil,
            subIssueAdded: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.SubIssueAdded? = nil,
            pullRequestReadyForReview: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReadyForReview? = nil,
            pullRequestLabeled: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestLabeled? = nil,
            pullRequestMergeConflict: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestMergeConflict? = nil,
            pullRequestReviewSubmitted: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewSubmitted? = nil,
            pullRequestReviewRequested: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewRequested? = nil,
            issueClosed: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueClosed? = nil,
            issueReopened: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.IssueReopened? = nil,
            pullRequestClosed: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestClosed? = nil,
            pullRequestReopened: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReopened? = nil,
            pullRequestConvertedToDraft: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestConvertedToDraft? = nil,
            pullRequestReviewDismissed: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewDismissed? = nil,
            pullRequestReviewThreadResolved: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewThreadResolved? = nil,
            pullRequestReviewThreadUnresolved: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.PullRequestReviewThreadUnresolved? = nil,
            automationCompleted: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.AutomationCompleted? = nil,
            automationFailed: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.AutomationFailed? = nil,
            codeScanningAlert: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.CodeScanningAlert? = nil,
            secretScanningAlert: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.SecretScanningAlert? = nil,
            dependabotAlert: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers.DependabotAlert? = nil
        ) {
            self.interval = interval
            self.issueOpened = issueOpened
            self.issueLabeled = issueLabeled
            self.workflowRun = workflowRun
            self.pullRequestOpened = pullRequestOpened
            self.pullRequestSynchronize = pullRequestSynchronize
            self.pullRequestMerged = pullRequestMerged
            self.issueComment = issueComment
            self.pullRequestComment = pullRequestComment
            self.discussionOpened = discussionOpened
            self.discussionUpdated = discussionUpdated
            self.discussionComment = discussionComment
            self.issueAssigned = issueAssigned
            self.pullRequestAssigned = pullRequestAssigned
            self.subIssueAdded = subIssueAdded
            self.pullRequestReadyForReview = pullRequestReadyForReview
            self.pullRequestLabeled = pullRequestLabeled
            self.pullRequestMergeConflict = pullRequestMergeConflict
            self.pullRequestReviewSubmitted = pullRequestReviewSubmitted
            self.pullRequestReviewRequested = pullRequestReviewRequested
            self.issueClosed = issueClosed
            self.issueReopened = issueReopened
            self.pullRequestClosed = pullRequestClosed
            self.pullRequestReopened = pullRequestReopened
            self.pullRequestConvertedToDraft = pullRequestConvertedToDraft
            self.pullRequestReviewDismissed = pullRequestReviewDismissed
            self.pullRequestReviewThreadResolved = pullRequestReviewThreadResolved
            self.pullRequestReviewThreadUnresolved = pullRequestReviewThreadUnresolved
            self.automationCompleted = automationCompleted
            self.automationFailed = automationFailed
            self.codeScanningAlert = codeScanningAlert
            self.secretScanningAlert = secretScanningAlert
            self.dependabotAlert = dependabotAlert
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Automations: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var name: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.CreatedBy
        public var tools: [Swift.String]?
        public var tagIds: [Swift.String]?
        public var unavailableTagIds: [Swift.String]?
        public var tagMembershipVersion: Swift.String?
        public var enabled: Bool?
        public var type: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.TypeValue?
        public var requireActorWritePermission: Bool?
        public var model: Swift.String?
        public var reasoningEffort: Swift.String?
        public var triggers: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers?

        public init(
            id: Swift.String,
            name: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.CreatedBy,
            tools: [Swift.String]? = nil,
            tagIds: [Swift.String]? = nil,
            unavailableTagIds: [Swift.String]? = nil,
            tagMembershipVersion: Swift.String? = nil,
            enabled: Bool? = nil,
            type: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.TypeValue? = nil,
            requireActorWritePermission: Bool? = nil,
            model: Swift.String? = nil,
            reasoningEffort: Swift.String? = nil,
            triggers: GitHubContracts8.Agents.Repos.Automations.Reply.List.Automations.Triggers? = nil
        ) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.createdBy = createdBy
            self.tools = tools
            self.tagIds = tagIds
            self.unavailableTagIds = unavailableTagIds
            self.tagMembershipVersion = tagMembershipVersion
            self.enabled = enabled
            self.type = type
            self.requireActorWritePermission = requireActorWritePermission
            self.model = model
            self.reasoningEffort = reasoningEffort
            self.triggers = triggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.Interval.Cadence {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "hourly": .hourly
            case "daily": .daily
            case "weekly": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .hourly: "hourly"
        case .daily: "daily"
        case .weekly: "weekly"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.Interval.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.Interval {
    public enum Cadence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hourly
        case daily
        case weekly
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.Interval {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueOpened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueLabeled.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueLabeled {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.WorkflowRun.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.WorkflowRun {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestOpened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestSynchronize.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestSynchronize {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestMerged.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestMerged {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueComment.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestComment.CommentTypes {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "timeline_comment": .timelineComment
            case "review_comment": .reviewComment
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .timelineComment: "timeline_comment"
        case .reviewComment: "review_comment"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestComment.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestComment {
    public enum CommentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timelineComment
        case reviewComment
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionOpened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionUpdated.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionUpdated {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionComment.CommentTypes {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "comment": .comment
            case "reply": .reply
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .comment: "comment"
        case .reply: "reply"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionComment.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionComment {
    public enum CommentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comment
        case reply
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueAssigned.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueAssigned {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestAssigned.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestAssigned {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.SubIssueAdded.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.SubIssueAdded {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReadyForReview.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReadyForReview {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestLabeled.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestLabeled {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestMergeConflict.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestMergeConflict {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewSubmitted.States {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "changes_requested": .changesRequested
            case "commented": .commented
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .approved: "approved"
        case .changesRequested: "changes_requested"
        case .commented: "commented"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewSubmitted.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewSubmitted {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case changesRequested
        case commented
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewSubmitted {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewRequested.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewRequested {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueClosed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueClosed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueReopened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueReopened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestClosed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestClosed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReopened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReopened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestConvertedToDraft.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestConvertedToDraft {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewDismissed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewDismissed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewThreadResolved.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewThreadResolved {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewThreadUnresolved.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewThreadUnresolved {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.AutomationCompleted.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.AutomationCompleted {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.AutomationFailed.Reasons {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "reported": .reported
            case "crashed": .crashed
            case "timed_out": .timedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .reported: "reported"
        case .crashed: "crashed"
        case .timedOut: "timed_out"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.AutomationFailed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.AutomationFailed {
    public enum Reasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reported
        case crashed
        case timedOut
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.AutomationFailed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.CodeScanningAlert.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.CodeScanningAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.SecretScanningAlert.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.SecretScanningAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DependabotAlert.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DependabotAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Interval: Hashable, Sendable, JSON.Coded {
        public var cadence: [GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.Interval.Cadence]
        public var hourUtc: Int64?
        public var dayOfWeek: Int64?
        public var minuteUtc: Int64?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.Interval.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            cadence: [GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.Interval.Cadence],
            hourUtc: Int64? = nil,
            dayOfWeek: Int64? = nil,
            minuteUtc: Int64? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.Interval.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.cadence = cadence
            self.hourUtc = hourUtc
            self.dayOfWeek = dayOfWeek
            self.minuteUtc = minuteUtc
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueOpened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueOpened.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueLabeled: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var labels: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueLabeled.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            labels: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueLabeled.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.labels = labels
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRun: Hashable, Sendable, JSON.Coded {
        public var workflows: [Swift.String]
        public var conclusions: [Swift.String]
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.WorkflowRun.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            workflows: [Swift.String],
            conclusions: [Swift.String],
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.WorkflowRun.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.workflows = workflows
            self.conclusions = conclusions
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestOpened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestSynchronize: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestSynchronize.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestSynchronize.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMerged: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestMerged.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestMerged.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueComment: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestComment: Hashable, Sendable, JSON.Coded {
        public var commentTypes: [GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestComment.CommentTypes]
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            commentTypes: [GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestComment.CommentTypes],
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.commentTypes = commentTypes
            self.query = query
            self.paths = paths
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionOpened: Hashable, Sendable, JSON.Coded {
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionUpdated: Hashable, Sendable, JSON.Coded {
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionUpdated.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionUpdated.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionComment: Hashable, Sendable, JSON.Coded {
        public var commentTypes: [GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionComment.CommentTypes]?
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            commentTypes: [GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionComment.CommentTypes]? = nil,
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.commentTypes = commentTypes
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueAssigned: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var assignees: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueAssigned.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            assignees: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueAssigned.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.assignees = assignees
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestAssigned: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var assignees: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestAssigned.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            assignees: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestAssigned.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.assignees = assignees
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubIssueAdded: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.SubIssueAdded.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.SubIssueAdded.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReadyForReview: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReadyForReview.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReadyForReview.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestLabeled: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var labels: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestLabeled.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            labels: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestLabeled.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.labels = labels
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMergeConflict: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestMergeConflict.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestMergeConflict.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewSubmitted: Hashable, Sendable, JSON.Coded {
        public var states: [GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewSubmitted.States]
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewSubmitted.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            states: [GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewSubmitted.States],
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewSubmitted.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.states = states
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewRequested: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewRequested.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewRequested.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueClosed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueClosed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueClosed.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueReopened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueReopened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueReopened.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestClosed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestClosed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestClosed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReopened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReopened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReopened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestConvertedToDraft: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestConvertedToDraft.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestConvertedToDraft.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewDismissed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewDismissed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewDismissed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewThreadResolved: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewThreadResolved.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewThreadResolved.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewThreadUnresolved: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewThreadUnresolved.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewThreadUnresolved.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationCompleted: Hashable, Sendable, JSON.Coded {
        public var automationIds: [Swift.String]
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.AutomationCompleted.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            automationIds: [Swift.String],
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.AutomationCompleted.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.automationIds = automationIds
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationFailed: Hashable, Sendable, JSON.Coded {
        public var automationIds: [Swift.String]
        public var reasons: [GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.AutomationFailed.Reasons]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.AutomationFailed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            automationIds: [Swift.String],
            reasons: [GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.AutomationFailed.Reasons]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.AutomationFailed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.automationIds = automationIds
            self.reasons = reasons
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.CodeScanningAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.CodeScanningAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.SecretScanningAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.SecretScanningAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependabotAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DependabotAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DependabotAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.ReasoningEffort.Choice {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "none": .none
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            case "max": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .none: "none"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .max: "max"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.ReasoningEffort {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("none"), .string("low"), .string("medium"), .string("high"), .string("xhigh"), .string("max")].contains(json) {
                    return .choice(try GitHubContracts8.Agents.Repos.Automations.Request.Create.ReasoningEffort.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .choice(let value): try GitHubContracts8.Agents.Repos.Automations.Request.Create.ReasoningEffort.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.ReasoningEffort {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case low
        case medium
        case high
        case xhigh
        case max
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "personal": .personal
            case "shared": .shared
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .personal: "personal"
        case .shared: "shared"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Triggers: Hashable, Sendable, JSON.Coded {
        public var interval: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.Interval?
        public var issueOpened: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueOpened?
        public var issueLabeled: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueLabeled?
        public var workflowRun: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.WorkflowRun?
        public var pullRequestOpened: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestOpened?
        public var pullRequestSynchronize: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestSynchronize?
        public var pullRequestMerged: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestMerged?
        public var issueComment: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueComment?
        public var pullRequestComment: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestComment?
        public var discussionOpened: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionOpened?
        public var discussionUpdated: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionUpdated?
        public var discussionComment: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionComment?
        public var issueAssigned: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueAssigned?
        public var pullRequestAssigned: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestAssigned?
        public var subIssueAdded: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.SubIssueAdded?
        public var pullRequestReadyForReview: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReadyForReview?
        public var pullRequestLabeled: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestLabeled?
        public var pullRequestMergeConflict: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestMergeConflict?
        public var pullRequestReviewSubmitted: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewSubmitted?
        public var pullRequestReviewRequested: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewRequested?
        public var issueClosed: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueClosed?
        public var issueReopened: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueReopened?
        public var pullRequestClosed: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestClosed?
        public var pullRequestReopened: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReopened?
        public var pullRequestConvertedToDraft: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestConvertedToDraft?
        public var pullRequestReviewDismissed: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewDismissed?
        public var pullRequestReviewThreadResolved: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewThreadResolved?
        public var pullRequestReviewThreadUnresolved: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewThreadUnresolved?
        public var automationCompleted: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.AutomationCompleted?
        public var automationFailed: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.AutomationFailed?
        public var codeScanningAlert: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.CodeScanningAlert?
        public var secretScanningAlert: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.SecretScanningAlert?
        public var dependabotAlert: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DependabotAlert?

        public init(
            interval: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.Interval? = nil,
            issueOpened: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueOpened? = nil,
            issueLabeled: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueLabeled? = nil,
            workflowRun: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.WorkflowRun? = nil,
            pullRequestOpened: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestOpened? = nil,
            pullRequestSynchronize: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestSynchronize? = nil,
            pullRequestMerged: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestMerged? = nil,
            issueComment: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueComment? = nil,
            pullRequestComment: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestComment? = nil,
            discussionOpened: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionOpened? = nil,
            discussionUpdated: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionUpdated? = nil,
            discussionComment: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DiscussionComment? = nil,
            issueAssigned: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueAssigned? = nil,
            pullRequestAssigned: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestAssigned? = nil,
            subIssueAdded: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.SubIssueAdded? = nil,
            pullRequestReadyForReview: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReadyForReview? = nil,
            pullRequestLabeled: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestLabeled? = nil,
            pullRequestMergeConflict: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestMergeConflict? = nil,
            pullRequestReviewSubmitted: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewSubmitted? = nil,
            pullRequestReviewRequested: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewRequested? = nil,
            issueClosed: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueClosed? = nil,
            issueReopened: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.IssueReopened? = nil,
            pullRequestClosed: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestClosed? = nil,
            pullRequestReopened: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReopened? = nil,
            pullRequestConvertedToDraft: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestConvertedToDraft? = nil,
            pullRequestReviewDismissed: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewDismissed? = nil,
            pullRequestReviewThreadResolved: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewThreadResolved? = nil,
            pullRequestReviewThreadUnresolved: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.PullRequestReviewThreadUnresolved? = nil,
            automationCompleted: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.AutomationCompleted? = nil,
            automationFailed: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.AutomationFailed? = nil,
            codeScanningAlert: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.CodeScanningAlert? = nil,
            secretScanningAlert: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.SecretScanningAlert? = nil,
            dependabotAlert: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers.DependabotAlert? = nil
        ) {
            self.interval = interval
            self.issueOpened = issueOpened
            self.issueLabeled = issueLabeled
            self.workflowRun = workflowRun
            self.pullRequestOpened = pullRequestOpened
            self.pullRequestSynchronize = pullRequestSynchronize
            self.pullRequestMerged = pullRequestMerged
            self.issueComment = issueComment
            self.pullRequestComment = pullRequestComment
            self.discussionOpened = discussionOpened
            self.discussionUpdated = discussionUpdated
            self.discussionComment = discussionComment
            self.issueAssigned = issueAssigned
            self.pullRequestAssigned = pullRequestAssigned
            self.subIssueAdded = subIssueAdded
            self.pullRequestReadyForReview = pullRequestReadyForReview
            self.pullRequestLabeled = pullRequestLabeled
            self.pullRequestMergeConflict = pullRequestMergeConflict
            self.pullRequestReviewSubmitted = pullRequestReviewSubmitted
            self.pullRequestReviewRequested = pullRequestReviewRequested
            self.issueClosed = issueClosed
            self.issueReopened = issueReopened
            self.pullRequestClosed = pullRequestClosed
            self.pullRequestReopened = pullRequestReopened
            self.pullRequestConvertedToDraft = pullRequestConvertedToDraft
            self.pullRequestReviewDismissed = pullRequestReviewDismissed
            self.pullRequestReviewThreadResolved = pullRequestReviewThreadResolved
            self.pullRequestReviewThreadUnresolved = pullRequestReviewThreadUnresolved
            self.automationCompleted = automationCompleted
            self.automationFailed = automationFailed
            self.codeScanningAlert = codeScanningAlert
            self.secretScanningAlert = secretScanningAlert
            self.dependabotAlert = dependabotAlert
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create {
    public enum ReasoningEffort: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case choice(GitHubContracts8.Agents.Repos.Automations.Request.Create.ReasoningEffort.Choice)
        case other(JSON)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case personal
        case shared
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "personal": .personal
            case "shared": .shared
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .personal: "personal"
        case .shared: "shared"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.Interval.Cadence {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "hourly": .hourly
            case "daily": .daily
            case "weekly": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .hourly: "hourly"
        case .daily: "daily"
        case .weekly: "weekly"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.Interval.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.Interval {
    public enum Cadence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hourly
        case daily
        case weekly
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.Interval {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueOpened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueLabeled.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueLabeled {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.WorkflowRun.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.WorkflowRun {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestOpened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestSynchronize.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestSynchronize {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestMerged.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestMerged {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueComment.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestComment.CommentTypes {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "timeline_comment": .timelineComment
            case "review_comment": .reviewComment
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .timelineComment: "timeline_comment"
        case .reviewComment: "review_comment"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestComment.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestComment {
    public enum CommentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timelineComment
        case reviewComment
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionOpened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionUpdated.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionUpdated {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionComment.CommentTypes {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "comment": .comment
            case "reply": .reply
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .comment: "comment"
        case .reply: "reply"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionComment.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionComment {
    public enum CommentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comment
        case reply
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueAssigned.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueAssigned {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestAssigned.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestAssigned {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.SubIssueAdded.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.SubIssueAdded {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReadyForReview.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReadyForReview {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestLabeled.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestLabeled {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestMergeConflict.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestMergeConflict {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewSubmitted.States {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "changes_requested": .changesRequested
            case "commented": .commented
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .approved: "approved"
        case .changesRequested: "changes_requested"
        case .commented: "commented"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewSubmitted.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewSubmitted {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case changesRequested
        case commented
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewSubmitted {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewRequested.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewRequested {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueClosed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueClosed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueReopened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueReopened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestClosed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestClosed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReopened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReopened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestConvertedToDraft.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestConvertedToDraft {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewDismissed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewDismissed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewThreadResolved.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewThreadResolved {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewThreadUnresolved.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewThreadUnresolved {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.AutomationCompleted.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.AutomationCompleted {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.AutomationFailed.Reasons {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "reported": .reported
            case "crashed": .crashed
            case "timed_out": .timedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .reported: "reported"
        case .crashed: "crashed"
        case .timedOut: "timed_out"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.AutomationFailed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.AutomationFailed {
    public enum Reasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reported
        case crashed
        case timedOut
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.AutomationFailed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.CodeScanningAlert.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.CodeScanningAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.SecretScanningAlert.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.SecretScanningAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DependabotAlert.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DependabotAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Interval: Hashable, Sendable, JSON.Coded {
        public var cadence: [GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.Interval.Cadence]
        public var hourUtc: Int64?
        public var dayOfWeek: Int64?
        public var minuteUtc: Int64?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.Interval.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            cadence: [GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.Interval.Cadence],
            hourUtc: Int64? = nil,
            dayOfWeek: Int64? = nil,
            minuteUtc: Int64? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.Interval.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.cadence = cadence
            self.hourUtc = hourUtc
            self.dayOfWeek = dayOfWeek
            self.minuteUtc = minuteUtc
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueOpened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueOpened.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueLabeled: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var labels: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueLabeled.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            labels: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueLabeled.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.labels = labels
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRun: Hashable, Sendable, JSON.Coded {
        public var workflows: [Swift.String]
        public var conclusions: [Swift.String]
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.WorkflowRun.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            workflows: [Swift.String],
            conclusions: [Swift.String],
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.WorkflowRun.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.workflows = workflows
            self.conclusions = conclusions
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestOpened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestSynchronize: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestSynchronize.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestSynchronize.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMerged: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestMerged.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestMerged.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueComment: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestComment: Hashable, Sendable, JSON.Coded {
        public var commentTypes: [GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestComment.CommentTypes]
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            commentTypes: [GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestComment.CommentTypes],
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.commentTypes = commentTypes
            self.query = query
            self.paths = paths
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionOpened: Hashable, Sendable, JSON.Coded {
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionUpdated: Hashable, Sendable, JSON.Coded {
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionUpdated.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionUpdated.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionComment: Hashable, Sendable, JSON.Coded {
        public var commentTypes: [GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionComment.CommentTypes]?
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            commentTypes: [GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionComment.CommentTypes]? = nil,
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.commentTypes = commentTypes
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueAssigned: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var assignees: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueAssigned.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            assignees: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueAssigned.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.assignees = assignees
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestAssigned: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var assignees: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestAssigned.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            assignees: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestAssigned.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.assignees = assignees
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubIssueAdded: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.SubIssueAdded.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.SubIssueAdded.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReadyForReview: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReadyForReview.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReadyForReview.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestLabeled: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var labels: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestLabeled.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            labels: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestLabeled.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.labels = labels
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMergeConflict: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestMergeConflict.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestMergeConflict.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewSubmitted: Hashable, Sendable, JSON.Coded {
        public var states: [GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewSubmitted.States]
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewSubmitted.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            states: [GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewSubmitted.States],
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewSubmitted.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.states = states
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewRequested: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewRequested.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewRequested.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueClosed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueClosed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueClosed.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueReopened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueReopened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueReopened.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestClosed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestClosed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestClosed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReopened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReopened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReopened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestConvertedToDraft: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestConvertedToDraft.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestConvertedToDraft.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewDismissed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewDismissed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewDismissed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewThreadResolved: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewThreadResolved.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewThreadResolved.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewThreadUnresolved: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewThreadUnresolved.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewThreadUnresolved.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationCompleted: Hashable, Sendable, JSON.Coded {
        public var automationIds: [Swift.String]
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.AutomationCompleted.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            automationIds: [Swift.String],
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.AutomationCompleted.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.automationIds = automationIds
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationFailed: Hashable, Sendable, JSON.Coded {
        public var automationIds: [Swift.String]
        public var reasons: [GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.AutomationFailed.Reasons]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.AutomationFailed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            automationIds: [Swift.String],
            reasons: [GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.AutomationFailed.Reasons]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.AutomationFailed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.automationIds = automationIds
            self.reasons = reasons
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.CodeScanningAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.CodeScanningAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.SecretScanningAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.SecretScanningAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependabotAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DependabotAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DependabotAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case personal
        case shared
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Triggers: Hashable, Sendable, JSON.Coded {
        public var interval: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.Interval?
        public var issueOpened: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueOpened?
        public var issueLabeled: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueLabeled?
        public var workflowRun: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.WorkflowRun?
        public var pullRequestOpened: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestOpened?
        public var pullRequestSynchronize: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestSynchronize?
        public var pullRequestMerged: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestMerged?
        public var issueComment: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueComment?
        public var pullRequestComment: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestComment?
        public var discussionOpened: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionOpened?
        public var discussionUpdated: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionUpdated?
        public var discussionComment: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionComment?
        public var issueAssigned: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueAssigned?
        public var pullRequestAssigned: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestAssigned?
        public var subIssueAdded: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.SubIssueAdded?
        public var pullRequestReadyForReview: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReadyForReview?
        public var pullRequestLabeled: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestLabeled?
        public var pullRequestMergeConflict: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestMergeConflict?
        public var pullRequestReviewSubmitted: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewSubmitted?
        public var pullRequestReviewRequested: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewRequested?
        public var issueClosed: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueClosed?
        public var issueReopened: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueReopened?
        public var pullRequestClosed: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestClosed?
        public var pullRequestReopened: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReopened?
        public var pullRequestConvertedToDraft: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestConvertedToDraft?
        public var pullRequestReviewDismissed: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewDismissed?
        public var pullRequestReviewThreadResolved: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewThreadResolved?
        public var pullRequestReviewThreadUnresolved: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewThreadUnresolved?
        public var automationCompleted: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.AutomationCompleted?
        public var automationFailed: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.AutomationFailed?
        public var codeScanningAlert: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.CodeScanningAlert?
        public var secretScanningAlert: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.SecretScanningAlert?
        public var dependabotAlert: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DependabotAlert?

        public init(
            interval: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.Interval? = nil,
            issueOpened: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueOpened? = nil,
            issueLabeled: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueLabeled? = nil,
            workflowRun: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.WorkflowRun? = nil,
            pullRequestOpened: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestOpened? = nil,
            pullRequestSynchronize: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestSynchronize? = nil,
            pullRequestMerged: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestMerged? = nil,
            issueComment: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueComment? = nil,
            pullRequestComment: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestComment? = nil,
            discussionOpened: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionOpened? = nil,
            discussionUpdated: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionUpdated? = nil,
            discussionComment: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DiscussionComment? = nil,
            issueAssigned: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueAssigned? = nil,
            pullRequestAssigned: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestAssigned? = nil,
            subIssueAdded: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.SubIssueAdded? = nil,
            pullRequestReadyForReview: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReadyForReview? = nil,
            pullRequestLabeled: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestLabeled? = nil,
            pullRequestMergeConflict: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestMergeConflict? = nil,
            pullRequestReviewSubmitted: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewSubmitted? = nil,
            pullRequestReviewRequested: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewRequested? = nil,
            issueClosed: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueClosed? = nil,
            issueReopened: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.IssueReopened? = nil,
            pullRequestClosed: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestClosed? = nil,
            pullRequestReopened: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReopened? = nil,
            pullRequestConvertedToDraft: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestConvertedToDraft? = nil,
            pullRequestReviewDismissed: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewDismissed? = nil,
            pullRequestReviewThreadResolved: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewThreadResolved? = nil,
            pullRequestReviewThreadUnresolved: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.PullRequestReviewThreadUnresolved? = nil,
            automationCompleted: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.AutomationCompleted? = nil,
            automationFailed: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.AutomationFailed? = nil,
            codeScanningAlert: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.CodeScanningAlert? = nil,
            secretScanningAlert: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.SecretScanningAlert? = nil,
            dependabotAlert: GitHubContracts8.Agents.Repos.Automations.Reply.Create.Triggers.DependabotAlert? = nil
        ) {
            self.interval = interval
            self.issueOpened = issueOpened
            self.issueLabeled = issueLabeled
            self.workflowRun = workflowRun
            self.pullRequestOpened = pullRequestOpened
            self.pullRequestSynchronize = pullRequestSynchronize
            self.pullRequestMerged = pullRequestMerged
            self.issueComment = issueComment
            self.pullRequestComment = pullRequestComment
            self.discussionOpened = discussionOpened
            self.discussionUpdated = discussionUpdated
            self.discussionComment = discussionComment
            self.issueAssigned = issueAssigned
            self.pullRequestAssigned = pullRequestAssigned
            self.subIssueAdded = subIssueAdded
            self.pullRequestReadyForReview = pullRequestReadyForReview
            self.pullRequestLabeled = pullRequestLabeled
            self.pullRequestMergeConflict = pullRequestMergeConflict
            self.pullRequestReviewSubmitted = pullRequestReviewSubmitted
            self.pullRequestReviewRequested = pullRequestReviewRequested
            self.issueClosed = issueClosed
            self.issueReopened = issueReopened
            self.pullRequestClosed = pullRequestClosed
            self.pullRequestReopened = pullRequestReopened
            self.pullRequestConvertedToDraft = pullRequestConvertedToDraft
            self.pullRequestReviewDismissed = pullRequestReviewDismissed
            self.pullRequestReviewThreadResolved = pullRequestReviewThreadResolved
            self.pullRequestReviewThreadUnresolved = pullRequestReviewThreadUnresolved
            self.automationCompleted = automationCompleted
            self.automationFailed = automationFailed
            self.codeScanningAlert = codeScanningAlert
            self.secretScanningAlert = secretScanningAlert
            self.dependabotAlert = dependabotAlert
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "personal": .personal
            case "shared": .shared
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .personal: "personal"
        case .shared: "shared"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.Interval.Cadence {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "hourly": .hourly
            case "daily": .daily
            case "weekly": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .hourly: "hourly"
        case .daily: "daily"
        case .weekly: "weekly"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.Interval.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.Interval {
    public enum Cadence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hourly
        case daily
        case weekly
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.Interval {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueOpened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueLabeled.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueLabeled {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.WorkflowRun.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.WorkflowRun {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestOpened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestSynchronize.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestSynchronize {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestMerged.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestMerged {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueComment.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestComment.CommentTypes {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "timeline_comment": .timelineComment
            case "review_comment": .reviewComment
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .timelineComment: "timeline_comment"
        case .reviewComment: "review_comment"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestComment.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestComment {
    public enum CommentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timelineComment
        case reviewComment
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionOpened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionUpdated.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionUpdated {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionComment.CommentTypes {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "comment": .comment
            case "reply": .reply
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .comment: "comment"
        case .reply: "reply"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionComment.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionComment {
    public enum CommentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comment
        case reply
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueAssigned.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueAssigned {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestAssigned.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestAssigned {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.SubIssueAdded.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.SubIssueAdded {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReadyForReview.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReadyForReview {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestLabeled.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestLabeled {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestMergeConflict.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestMergeConflict {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewSubmitted.States {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "changes_requested": .changesRequested
            case "commented": .commented
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .approved: "approved"
        case .changesRequested: "changes_requested"
        case .commented: "commented"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewSubmitted.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewSubmitted {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case changesRequested
        case commented
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewSubmitted {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewRequested.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewRequested {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueClosed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueClosed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueReopened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueReopened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestClosed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestClosed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReopened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReopened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestConvertedToDraft.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestConvertedToDraft {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewDismissed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewDismissed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewThreadResolved.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewThreadResolved {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewThreadUnresolved.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewThreadUnresolved {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.AutomationCompleted.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.AutomationCompleted {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.AutomationFailed.Reasons {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "reported": .reported
            case "crashed": .crashed
            case "timed_out": .timedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .reported: "reported"
        case .crashed: "crashed"
        case .timedOut: "timed_out"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.AutomationFailed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.AutomationFailed {
    public enum Reasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reported
        case crashed
        case timedOut
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.AutomationFailed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.CodeScanningAlert.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.CodeScanningAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.SecretScanningAlert.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.SecretScanningAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DependabotAlert.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DependabotAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Interval: Hashable, Sendable, JSON.Coded {
        public var cadence: [GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.Interval.Cadence]
        public var hourUtc: Int64?
        public var dayOfWeek: Int64?
        public var minuteUtc: Int64?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.Interval.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            cadence: [GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.Interval.Cadence],
            hourUtc: Int64? = nil,
            dayOfWeek: Int64? = nil,
            minuteUtc: Int64? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.Interval.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.cadence = cadence
            self.hourUtc = hourUtc
            self.dayOfWeek = dayOfWeek
            self.minuteUtc = minuteUtc
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueOpened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueOpened.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueLabeled: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var labels: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueLabeled.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            labels: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueLabeled.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.labels = labels
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRun: Hashable, Sendable, JSON.Coded {
        public var workflows: [Swift.String]
        public var conclusions: [Swift.String]
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.WorkflowRun.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            workflows: [Swift.String],
            conclusions: [Swift.String],
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.WorkflowRun.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.workflows = workflows
            self.conclusions = conclusions
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestOpened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestSynchronize: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestSynchronize.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestSynchronize.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMerged: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestMerged.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestMerged.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueComment: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestComment: Hashable, Sendable, JSON.Coded {
        public var commentTypes: [GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestComment.CommentTypes]
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            commentTypes: [GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestComment.CommentTypes],
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.commentTypes = commentTypes
            self.query = query
            self.paths = paths
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionOpened: Hashable, Sendable, JSON.Coded {
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionUpdated: Hashable, Sendable, JSON.Coded {
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionUpdated.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionUpdated.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionComment: Hashable, Sendable, JSON.Coded {
        public var commentTypes: [GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionComment.CommentTypes]?
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            commentTypes: [GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionComment.CommentTypes]? = nil,
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.commentTypes = commentTypes
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueAssigned: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var assignees: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueAssigned.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            assignees: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueAssigned.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.assignees = assignees
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestAssigned: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var assignees: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestAssigned.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            assignees: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestAssigned.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.assignees = assignees
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubIssueAdded: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.SubIssueAdded.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.SubIssueAdded.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReadyForReview: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReadyForReview.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReadyForReview.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestLabeled: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var labels: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestLabeled.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            labels: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestLabeled.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.labels = labels
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMergeConflict: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestMergeConflict.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestMergeConflict.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewSubmitted: Hashable, Sendable, JSON.Coded {
        public var states: [GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewSubmitted.States]
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewSubmitted.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            states: [GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewSubmitted.States],
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewSubmitted.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.states = states
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewRequested: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewRequested.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewRequested.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueClosed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueClosed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueClosed.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueReopened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueReopened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueReopened.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestClosed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestClosed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestClosed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReopened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReopened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReopened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestConvertedToDraft: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestConvertedToDraft.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestConvertedToDraft.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewDismissed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewDismissed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewDismissed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewThreadResolved: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewThreadResolved.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewThreadResolved.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewThreadUnresolved: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewThreadUnresolved.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewThreadUnresolved.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationCompleted: Hashable, Sendable, JSON.Coded {
        public var automationIds: [Swift.String]
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.AutomationCompleted.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(automationIds: [Swift.String], writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.AutomationCompleted.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.automationIds = automationIds
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationFailed: Hashable, Sendable, JSON.Coded {
        public var automationIds: [Swift.String]
        public var reasons: [GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.AutomationFailed.Reasons]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.AutomationFailed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            automationIds: [Swift.String],
            reasons: [GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.AutomationFailed.Reasons]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.AutomationFailed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.automationIds = automationIds
            self.reasons = reasons
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.CodeScanningAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.CodeScanningAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.SecretScanningAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.SecretScanningAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependabotAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DependabotAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DependabotAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case personal
        case shared
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Triggers: Hashable, Sendable, JSON.Coded {
        public var interval: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.Interval?
        public var issueOpened: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueOpened?
        public var issueLabeled: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueLabeled?
        public var workflowRun: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.WorkflowRun?
        public var pullRequestOpened: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestOpened?
        public var pullRequestSynchronize: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestSynchronize?
        public var pullRequestMerged: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestMerged?
        public var issueComment: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueComment?
        public var pullRequestComment: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestComment?
        public var discussionOpened: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionOpened?
        public var discussionUpdated: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionUpdated?
        public var discussionComment: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionComment?
        public var issueAssigned: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueAssigned?
        public var pullRequestAssigned: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestAssigned?
        public var subIssueAdded: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.SubIssueAdded?
        public var pullRequestReadyForReview: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReadyForReview?
        public var pullRequestLabeled: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestLabeled?
        public var pullRequestMergeConflict: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestMergeConflict?
        public var pullRequestReviewSubmitted: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewSubmitted?
        public var pullRequestReviewRequested: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewRequested?
        public var issueClosed: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueClosed?
        public var issueReopened: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueReopened?
        public var pullRequestClosed: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestClosed?
        public var pullRequestReopened: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReopened?
        public var pullRequestConvertedToDraft: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestConvertedToDraft?
        public var pullRequestReviewDismissed: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewDismissed?
        public var pullRequestReviewThreadResolved: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewThreadResolved?
        public var pullRequestReviewThreadUnresolved: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewThreadUnresolved?
        public var automationCompleted: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.AutomationCompleted?
        public var automationFailed: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.AutomationFailed?
        public var codeScanningAlert: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.CodeScanningAlert?
        public var secretScanningAlert: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.SecretScanningAlert?
        public var dependabotAlert: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DependabotAlert?

        public init(
            interval: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.Interval? = nil,
            issueOpened: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueOpened? = nil,
            issueLabeled: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueLabeled? = nil,
            workflowRun: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.WorkflowRun? = nil,
            pullRequestOpened: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestOpened? = nil,
            pullRequestSynchronize: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestSynchronize? = nil,
            pullRequestMerged: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestMerged? = nil,
            issueComment: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueComment? = nil,
            pullRequestComment: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestComment? = nil,
            discussionOpened: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionOpened? = nil,
            discussionUpdated: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionUpdated? = nil,
            discussionComment: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DiscussionComment? = nil,
            issueAssigned: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueAssigned? = nil,
            pullRequestAssigned: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestAssigned? = nil,
            subIssueAdded: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.SubIssueAdded? = nil,
            pullRequestReadyForReview: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReadyForReview? = nil,
            pullRequestLabeled: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestLabeled? = nil,
            pullRequestMergeConflict: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestMergeConflict? = nil,
            pullRequestReviewSubmitted: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewSubmitted? = nil,
            pullRequestReviewRequested: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewRequested? = nil,
            issueClosed: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueClosed? = nil,
            issueReopened: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.IssueReopened? = nil,
            pullRequestClosed: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestClosed? = nil,
            pullRequestReopened: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReopened? = nil,
            pullRequestConvertedToDraft: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestConvertedToDraft? = nil,
            pullRequestReviewDismissed: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewDismissed? = nil,
            pullRequestReviewThreadResolved: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewThreadResolved? = nil,
            pullRequestReviewThreadUnresolved: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.PullRequestReviewThreadUnresolved? = nil,
            automationCompleted: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.AutomationCompleted? = nil,
            automationFailed: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.AutomationFailed? = nil,
            codeScanningAlert: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.CodeScanningAlert? = nil,
            secretScanningAlert: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.SecretScanningAlert? = nil,
            dependabotAlert: GitHubContracts8.Agents.Repos.Automations.Reply.Get.Triggers.DependabotAlert? = nil
        ) {
            self.interval = interval
            self.issueOpened = issueOpened
            self.issueLabeled = issueLabeled
            self.workflowRun = workflowRun
            self.pullRequestOpened = pullRequestOpened
            self.pullRequestSynchronize = pullRequestSynchronize
            self.pullRequestMerged = pullRequestMerged
            self.issueComment = issueComment
            self.pullRequestComment = pullRequestComment
            self.discussionOpened = discussionOpened
            self.discussionUpdated = discussionUpdated
            self.discussionComment = discussionComment
            self.issueAssigned = issueAssigned
            self.pullRequestAssigned = pullRequestAssigned
            self.subIssueAdded = subIssueAdded
            self.pullRequestReadyForReview = pullRequestReadyForReview
            self.pullRequestLabeled = pullRequestLabeled
            self.pullRequestMergeConflict = pullRequestMergeConflict
            self.pullRequestReviewSubmitted = pullRequestReviewSubmitted
            self.pullRequestReviewRequested = pullRequestReviewRequested
            self.issueClosed = issueClosed
            self.issueReopened = issueReopened
            self.pullRequestClosed = pullRequestClosed
            self.pullRequestReopened = pullRequestReopened
            self.pullRequestConvertedToDraft = pullRequestConvertedToDraft
            self.pullRequestReviewDismissed = pullRequestReviewDismissed
            self.pullRequestReviewThreadResolved = pullRequestReviewThreadResolved
            self.pullRequestReviewThreadUnresolved = pullRequestReviewThreadUnresolved
            self.automationCompleted = automationCompleted
            self.automationFailed = automationFailed
            self.codeScanningAlert = codeScanningAlert
            self.secretScanningAlert = secretScanningAlert
            self.dependabotAlert = dependabotAlert
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.ReasoningEffort.Choice {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "none": .none
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            case "max": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .none: "none"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .max: "max"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.ReasoningEffort {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("none"), .string("low"), .string("medium"), .string("high"), .string("xhigh"), .string("max")].contains(json) {
                    return .choice(try GitHubContracts8.Agents.Repos.Automations.Request.Update.ReasoningEffort.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .choice(let value): try GitHubContracts8.Agents.Repos.Automations.Request.Update.ReasoningEffort.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.ReasoningEffort {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case low
        case medium
        case high
        case xhigh
        case max
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.Interval.Cadence {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "hourly": .hourly
            case "daily": .daily
            case "weekly": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .hourly: "hourly"
        case .daily: "daily"
        case .weekly: "weekly"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.Interval.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.Interval {
    public enum Cadence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hourly
        case daily
        case weekly
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.Interval {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueOpened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueLabeled.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueLabeled {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.WorkflowRun.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.WorkflowRun {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestOpened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestSynchronize.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestSynchronize {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestMerged.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestMerged {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueComment.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestComment.CommentTypes {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "timeline_comment": .timelineComment
            case "review_comment": .reviewComment
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .timelineComment: "timeline_comment"
        case .reviewComment: "review_comment"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestComment.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestComment {
    public enum CommentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timelineComment
        case reviewComment
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionOpened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionUpdated.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionUpdated {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionComment.CommentTypes {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "comment": .comment
            case "reply": .reply
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .comment: "comment"
        case .reply: "reply"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionComment.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionComment {
    public enum CommentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comment
        case reply
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueAssigned.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueAssigned {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestAssigned.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestAssigned {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.SubIssueAdded.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.SubIssueAdded {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReadyForReview.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReadyForReview {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestLabeled.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestLabeled {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestMergeConflict.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestMergeConflict {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewSubmitted.States {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "changes_requested": .changesRequested
            case "commented": .commented
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .approved: "approved"
        case .changesRequested: "changes_requested"
        case .commented: "commented"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewSubmitted.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewSubmitted {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case changesRequested
        case commented
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewSubmitted {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewRequested.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewRequested {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueClosed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueClosed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueReopened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueReopened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestClosed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestClosed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReopened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReopened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestConvertedToDraft.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestConvertedToDraft {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewDismissed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewDismissed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewThreadResolved.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewThreadResolved {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewThreadUnresolved.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewThreadUnresolved {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.AutomationCompleted.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.AutomationCompleted {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.AutomationFailed.Reasons {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "reported": .reported
            case "crashed": .crashed
            case "timed_out": .timedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .reported: "reported"
        case .crashed: "crashed"
        case .timedOut: "timed_out"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.AutomationFailed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.AutomationFailed {
    public enum Reasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reported
        case crashed
        case timedOut
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.AutomationFailed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.CodeScanningAlert.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.CodeScanningAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.SecretScanningAlert.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.SecretScanningAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DependabotAlert.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DependabotAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Interval: Hashable, Sendable, JSON.Coded {
        public var cadence: [GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.Interval.Cadence]
        public var hourUtc: Int64?
        public var dayOfWeek: Int64?
        public var minuteUtc: Int64?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.Interval.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            cadence: [GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.Interval.Cadence],
            hourUtc: Int64? = nil,
            dayOfWeek: Int64? = nil,
            minuteUtc: Int64? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.Interval.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.cadence = cadence
            self.hourUtc = hourUtc
            self.dayOfWeek = dayOfWeek
            self.minuteUtc = minuteUtc
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueOpened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueOpened.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueLabeled: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var labels: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueLabeled.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            labels: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueLabeled.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.labels = labels
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRun: Hashable, Sendable, JSON.Coded {
        public var workflows: [Swift.String]
        public var conclusions: [Swift.String]
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.WorkflowRun.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            workflows: [Swift.String],
            conclusions: [Swift.String],
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.WorkflowRun.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.workflows = workflows
            self.conclusions = conclusions
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestOpened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestSynchronize: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestSynchronize.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestSynchronize.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMerged: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestMerged.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestMerged.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueComment: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestComment: Hashable, Sendable, JSON.Coded {
        public var commentTypes: [GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestComment.CommentTypes]
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            commentTypes: [GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestComment.CommentTypes],
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.commentTypes = commentTypes
            self.query = query
            self.paths = paths
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionOpened: Hashable, Sendable, JSON.Coded {
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionUpdated: Hashable, Sendable, JSON.Coded {
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionUpdated.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionUpdated.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionComment: Hashable, Sendable, JSON.Coded {
        public var commentTypes: [GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionComment.CommentTypes]?
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            commentTypes: [GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionComment.CommentTypes]? = nil,
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.commentTypes = commentTypes
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueAssigned: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var assignees: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueAssigned.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            assignees: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueAssigned.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.assignees = assignees
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestAssigned: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var assignees: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestAssigned.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            assignees: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestAssigned.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.assignees = assignees
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubIssueAdded: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.SubIssueAdded.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.SubIssueAdded.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReadyForReview: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReadyForReview.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReadyForReview.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestLabeled: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var labels: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestLabeled.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            labels: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestLabeled.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.labels = labels
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMergeConflict: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestMergeConflict.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestMergeConflict.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewSubmitted: Hashable, Sendable, JSON.Coded {
        public var states: [GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewSubmitted.States]
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewSubmitted.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            states: [GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewSubmitted.States],
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewSubmitted.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.states = states
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewRequested: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewRequested.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewRequested.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueClosed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueClosed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueClosed.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueReopened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueReopened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueReopened.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestClosed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestClosed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestClosed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReopened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReopened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReopened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestConvertedToDraft: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestConvertedToDraft.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestConvertedToDraft.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewDismissed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewDismissed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewDismissed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewThreadResolved: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewThreadResolved.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewThreadResolved.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewThreadUnresolved: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewThreadUnresolved.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewThreadUnresolved.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationCompleted: Hashable, Sendable, JSON.Coded {
        public var automationIds: [Swift.String]
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.AutomationCompleted.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            automationIds: [Swift.String],
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.AutomationCompleted.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.automationIds = automationIds
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationFailed: Hashable, Sendable, JSON.Coded {
        public var automationIds: [Swift.String]
        public var reasons: [GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.AutomationFailed.Reasons]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.AutomationFailed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            automationIds: [Swift.String],
            reasons: [GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.AutomationFailed.Reasons]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.AutomationFailed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.automationIds = automationIds
            self.reasons = reasons
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.CodeScanningAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.CodeScanningAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.SecretScanningAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.SecretScanningAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependabotAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DependabotAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DependabotAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update {
    public enum ReasoningEffort: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case choice(GitHubContracts8.Agents.Repos.Automations.Request.Update.ReasoningEffort.Choice)
        case other(JSON)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Triggers: Hashable, Sendable, JSON.Coded {
        public var interval: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.Interval?
        public var issueOpened: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueOpened?
        public var issueLabeled: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueLabeled?
        public var workflowRun: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.WorkflowRun?
        public var pullRequestOpened: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestOpened?
        public var pullRequestSynchronize: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestSynchronize?
        public var pullRequestMerged: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestMerged?
        public var issueComment: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueComment?
        public var pullRequestComment: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestComment?
        public var discussionOpened: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionOpened?
        public var discussionUpdated: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionUpdated?
        public var discussionComment: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionComment?
        public var issueAssigned: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueAssigned?
        public var pullRequestAssigned: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestAssigned?
        public var subIssueAdded: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.SubIssueAdded?
        public var pullRequestReadyForReview: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReadyForReview?
        public var pullRequestLabeled: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestLabeled?
        public var pullRequestMergeConflict: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestMergeConflict?
        public var pullRequestReviewSubmitted: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewSubmitted?
        public var pullRequestReviewRequested: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewRequested?
        public var issueClosed: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueClosed?
        public var issueReopened: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueReopened?
        public var pullRequestClosed: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestClosed?
        public var pullRequestReopened: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReopened?
        public var pullRequestConvertedToDraft: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestConvertedToDraft?
        public var pullRequestReviewDismissed: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewDismissed?
        public var pullRequestReviewThreadResolved: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewThreadResolved?
        public var pullRequestReviewThreadUnresolved: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewThreadUnresolved?
        public var automationCompleted: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.AutomationCompleted?
        public var automationFailed: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.AutomationFailed?
        public var codeScanningAlert: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.CodeScanningAlert?
        public var secretScanningAlert: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.SecretScanningAlert?
        public var dependabotAlert: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DependabotAlert?

        public init(
            interval: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.Interval? = nil,
            issueOpened: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueOpened? = nil,
            issueLabeled: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueLabeled? = nil,
            workflowRun: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.WorkflowRun? = nil,
            pullRequestOpened: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestOpened? = nil,
            pullRequestSynchronize: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestSynchronize? = nil,
            pullRequestMerged: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestMerged? = nil,
            issueComment: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueComment? = nil,
            pullRequestComment: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestComment? = nil,
            discussionOpened: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionOpened? = nil,
            discussionUpdated: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionUpdated? = nil,
            discussionComment: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DiscussionComment? = nil,
            issueAssigned: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueAssigned? = nil,
            pullRequestAssigned: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestAssigned? = nil,
            subIssueAdded: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.SubIssueAdded? = nil,
            pullRequestReadyForReview: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReadyForReview? = nil,
            pullRequestLabeled: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestLabeled? = nil,
            pullRequestMergeConflict: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestMergeConflict? = nil,
            pullRequestReviewSubmitted: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewSubmitted? = nil,
            pullRequestReviewRequested: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewRequested? = nil,
            issueClosed: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueClosed? = nil,
            issueReopened: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.IssueReopened? = nil,
            pullRequestClosed: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestClosed? = nil,
            pullRequestReopened: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReopened? = nil,
            pullRequestConvertedToDraft: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestConvertedToDraft? = nil,
            pullRequestReviewDismissed: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewDismissed? = nil,
            pullRequestReviewThreadResolved: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewThreadResolved? = nil,
            pullRequestReviewThreadUnresolved: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.PullRequestReviewThreadUnresolved? = nil,
            automationCompleted: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.AutomationCompleted? = nil,
            automationFailed: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.AutomationFailed? = nil,
            codeScanningAlert: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.CodeScanningAlert? = nil,
            secretScanningAlert: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.SecretScanningAlert? = nil,
            dependabotAlert: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers.DependabotAlert? = nil
        ) {
            self.interval = interval
            self.issueOpened = issueOpened
            self.issueLabeled = issueLabeled
            self.workflowRun = workflowRun
            self.pullRequestOpened = pullRequestOpened
            self.pullRequestSynchronize = pullRequestSynchronize
            self.pullRequestMerged = pullRequestMerged
            self.issueComment = issueComment
            self.pullRequestComment = pullRequestComment
            self.discussionOpened = discussionOpened
            self.discussionUpdated = discussionUpdated
            self.discussionComment = discussionComment
            self.issueAssigned = issueAssigned
            self.pullRequestAssigned = pullRequestAssigned
            self.subIssueAdded = subIssueAdded
            self.pullRequestReadyForReview = pullRequestReadyForReview
            self.pullRequestLabeled = pullRequestLabeled
            self.pullRequestMergeConflict = pullRequestMergeConflict
            self.pullRequestReviewSubmitted = pullRequestReviewSubmitted
            self.pullRequestReviewRequested = pullRequestReviewRequested
            self.issueClosed = issueClosed
            self.issueReopened = issueReopened
            self.pullRequestClosed = pullRequestClosed
            self.pullRequestReopened = pullRequestReopened
            self.pullRequestConvertedToDraft = pullRequestConvertedToDraft
            self.pullRequestReviewDismissed = pullRequestReviewDismissed
            self.pullRequestReviewThreadResolved = pullRequestReviewThreadResolved
            self.pullRequestReviewThreadUnresolved = pullRequestReviewThreadUnresolved
            self.automationCompleted = automationCompleted
            self.automationFailed = automationFailed
            self.codeScanningAlert = codeScanningAlert
            self.secretScanningAlert = secretScanningAlert
            self.dependabotAlert = dependabotAlert
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "personal": .personal
            case "shared": .shared
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .personal: "personal"
        case .shared: "shared"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.Interval.Cadence {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "hourly": .hourly
            case "daily": .daily
            case "weekly": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .hourly: "hourly"
        case .daily: "daily"
        case .weekly: "weekly"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.Interval.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.Interval {
    public enum Cadence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hourly
        case daily
        case weekly
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.Interval {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueOpened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueLabeled.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueLabeled {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.WorkflowRun.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.WorkflowRun {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestOpened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestSynchronize.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestSynchronize {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestMerged.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestMerged {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueComment.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestComment.CommentTypes {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "timeline_comment": .timelineComment
            case "review_comment": .reviewComment
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .timelineComment: "timeline_comment"
        case .reviewComment: "review_comment"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestComment.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestComment {
    public enum CommentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timelineComment
        case reviewComment
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionOpened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionUpdated.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionUpdated {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionComment.CommentTypes {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "comment": .comment
            case "reply": .reply
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .comment: "comment"
        case .reply: "reply"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionComment.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionComment {
    public enum CommentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comment
        case reply
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueAssigned.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueAssigned {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestAssigned.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestAssigned {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.SubIssueAdded.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.SubIssueAdded {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReadyForReview.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReadyForReview {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestLabeled.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestLabeled {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestMergeConflict.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestMergeConflict {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewSubmitted.States {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "changes_requested": .changesRequested
            case "commented": .commented
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .approved: "approved"
        case .changesRequested: "changes_requested"
        case .commented: "commented"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewSubmitted.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewSubmitted {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case changesRequested
        case commented
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewSubmitted {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewRequested.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewRequested {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueClosed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueClosed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueReopened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueReopened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestClosed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestClosed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReopened.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReopened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestConvertedToDraft.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestConvertedToDraft {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewDismissed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewDismissed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewThreadResolved.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewThreadResolved {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewThreadUnresolved.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewThreadUnresolved {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.AutomationCompleted.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.AutomationCompleted {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.AutomationFailed.Reasons {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "reported": .reported
            case "crashed": .crashed
            case "timed_out": .timedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .reported: "reported"
        case .crashed: "crashed"
        case .timedOut: "timed_out"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.AutomationFailed.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.AutomationFailed {
    public enum Reasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reported
        case crashed
        case timedOut
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.AutomationFailed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.CodeScanningAlert.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.CodeScanningAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.SecretScanningAlert.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.SecretScanningAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DependabotAlert.WriteScope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "repository": .repository
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .trigger: "trigger"
        case .repository: "repository"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DependabotAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Interval: Hashable, Sendable, JSON.Coded {
        public var cadence: [GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.Interval.Cadence]
        public var hourUtc: Int64?
        public var dayOfWeek: Int64?
        public var minuteUtc: Int64?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.Interval.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            cadence: [GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.Interval.Cadence],
            hourUtc: Int64? = nil,
            dayOfWeek: Int64? = nil,
            minuteUtc: Int64? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.Interval.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.cadence = cadence
            self.hourUtc = hourUtc
            self.dayOfWeek = dayOfWeek
            self.minuteUtc = minuteUtc
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueOpened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueOpened.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueLabeled: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var labels: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueLabeled.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            labels: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueLabeled.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.labels = labels
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRun: Hashable, Sendable, JSON.Coded {
        public var workflows: [Swift.String]
        public var conclusions: [Swift.String]
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.WorkflowRun.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            workflows: [Swift.String],
            conclusions: [Swift.String],
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.WorkflowRun.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.workflows = workflows
            self.conclusions = conclusions
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestOpened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestSynchronize: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestSynchronize.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestSynchronize.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMerged: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestMerged.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestMerged.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueComment: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestComment: Hashable, Sendable, JSON.Coded {
        public var commentTypes: [GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestComment.CommentTypes]
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            commentTypes: [GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestComment.CommentTypes],
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.commentTypes = commentTypes
            self.query = query
            self.paths = paths
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionOpened: Hashable, Sendable, JSON.Coded {
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionUpdated: Hashable, Sendable, JSON.Coded {
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionUpdated.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionUpdated.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionComment: Hashable, Sendable, JSON.Coded {
        public var commentTypes: [GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionComment.CommentTypes]?
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            commentTypes: [GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionComment.CommentTypes]? = nil,
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.commentTypes = commentTypes
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueAssigned: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var assignees: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueAssigned.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            assignees: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueAssigned.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.assignees = assignees
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestAssigned: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var assignees: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestAssigned.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            assignees: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestAssigned.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.assignees = assignees
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubIssueAdded: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.SubIssueAdded.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.SubIssueAdded.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReadyForReview: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReadyForReview.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReadyForReview.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestLabeled: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var labels: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestLabeled.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            labels: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestLabeled.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.labels = labels
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMergeConflict: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestMergeConflict.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestMergeConflict.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewSubmitted: Hashable, Sendable, JSON.Coded {
        public var states: [GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewSubmitted.States]
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewSubmitted.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            states: [GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewSubmitted.States],
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewSubmitted.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.states = states
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewRequested: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewRequested.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewRequested.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueClosed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueClosed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueClosed.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueReopened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueReopened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueReopened.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestClosed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestClosed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestClosed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReopened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReopened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReopened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestConvertedToDraft: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestConvertedToDraft.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestConvertedToDraft.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewDismissed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewDismissed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewDismissed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewThreadResolved: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewThreadResolved.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewThreadResolved.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewThreadUnresolved: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewThreadUnresolved.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewThreadUnresolved.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationCompleted: Hashable, Sendable, JSON.Coded {
        public var automationIds: [Swift.String]
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.AutomationCompleted.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            automationIds: [Swift.String],
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.AutomationCompleted.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.automationIds = automationIds
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationFailed: Hashable, Sendable, JSON.Coded {
        public var automationIds: [Swift.String]
        public var reasons: [GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.AutomationFailed.Reasons]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.AutomationFailed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            automationIds: [Swift.String],
            reasons: [GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.AutomationFailed.Reasons]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.AutomationFailed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.automationIds = automationIds
            self.reasons = reasons
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.CodeScanningAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.CodeScanningAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.SecretScanningAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.SecretScanningAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependabotAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DependabotAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DependabotAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case personal
        case shared
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Triggers: Hashable, Sendable, JSON.Coded {
        public var interval: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.Interval?
        public var issueOpened: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueOpened?
        public var issueLabeled: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueLabeled?
        public var workflowRun: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.WorkflowRun?
        public var pullRequestOpened: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestOpened?
        public var pullRequestSynchronize: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestSynchronize?
        public var pullRequestMerged: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestMerged?
        public var issueComment: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueComment?
        public var pullRequestComment: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestComment?
        public var discussionOpened: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionOpened?
        public var discussionUpdated: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionUpdated?
        public var discussionComment: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionComment?
        public var issueAssigned: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueAssigned?
        public var pullRequestAssigned: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestAssigned?
        public var subIssueAdded: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.SubIssueAdded?
        public var pullRequestReadyForReview: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReadyForReview?
        public var pullRequestLabeled: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestLabeled?
        public var pullRequestMergeConflict: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestMergeConflict?
        public var pullRequestReviewSubmitted: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewSubmitted?
        public var pullRequestReviewRequested: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewRequested?
        public var issueClosed: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueClosed?
        public var issueReopened: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueReopened?
        public var pullRequestClosed: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestClosed?
        public var pullRequestReopened: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReopened?
        public var pullRequestConvertedToDraft: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestConvertedToDraft?
        public var pullRequestReviewDismissed: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewDismissed?
        public var pullRequestReviewThreadResolved: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewThreadResolved?
        public var pullRequestReviewThreadUnresolved: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewThreadUnresolved?
        public var automationCompleted: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.AutomationCompleted?
        public var automationFailed: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.AutomationFailed?
        public var codeScanningAlert: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.CodeScanningAlert?
        public var secretScanningAlert: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.SecretScanningAlert?
        public var dependabotAlert: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DependabotAlert?

        public init(
            interval: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.Interval? = nil,
            issueOpened: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueOpened? = nil,
            issueLabeled: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueLabeled? = nil,
            workflowRun: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.WorkflowRun? = nil,
            pullRequestOpened: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestOpened? = nil,
            pullRequestSynchronize: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestSynchronize? = nil,
            pullRequestMerged: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestMerged? = nil,
            issueComment: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueComment? = nil,
            pullRequestComment: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestComment? = nil,
            discussionOpened: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionOpened? = nil,
            discussionUpdated: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionUpdated? = nil,
            discussionComment: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DiscussionComment? = nil,
            issueAssigned: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueAssigned? = nil,
            pullRequestAssigned: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestAssigned? = nil,
            subIssueAdded: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.SubIssueAdded? = nil,
            pullRequestReadyForReview: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReadyForReview? = nil,
            pullRequestLabeled: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestLabeled? = nil,
            pullRequestMergeConflict: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestMergeConflict? = nil,
            pullRequestReviewSubmitted: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewSubmitted? = nil,
            pullRequestReviewRequested: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewRequested? = nil,
            issueClosed: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueClosed? = nil,
            issueReopened: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.IssueReopened? = nil,
            pullRequestClosed: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestClosed? = nil,
            pullRequestReopened: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReopened? = nil,
            pullRequestConvertedToDraft: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestConvertedToDraft? = nil,
            pullRequestReviewDismissed: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewDismissed? = nil,
            pullRequestReviewThreadResolved: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewThreadResolved? = nil,
            pullRequestReviewThreadUnresolved: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.PullRequestReviewThreadUnresolved? = nil,
            automationCompleted: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.AutomationCompleted? = nil,
            automationFailed: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.AutomationFailed? = nil,
            codeScanningAlert: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.CodeScanningAlert? = nil,
            secretScanningAlert: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.SecretScanningAlert? = nil,
            dependabotAlert: GitHubContracts8.Agents.Repos.Automations.Reply.Update.Triggers.DependabotAlert? = nil
        ) {
            self.interval = interval
            self.issueOpened = issueOpened
            self.issueLabeled = issueLabeled
            self.workflowRun = workflowRun
            self.pullRequestOpened = pullRequestOpened
            self.pullRequestSynchronize = pullRequestSynchronize
            self.pullRequestMerged = pullRequestMerged
            self.issueComment = issueComment
            self.pullRequestComment = pullRequestComment
            self.discussionOpened = discussionOpened
            self.discussionUpdated = discussionUpdated
            self.discussionComment = discussionComment
            self.issueAssigned = issueAssigned
            self.pullRequestAssigned = pullRequestAssigned
            self.subIssueAdded = subIssueAdded
            self.pullRequestReadyForReview = pullRequestReadyForReview
            self.pullRequestLabeled = pullRequestLabeled
            self.pullRequestMergeConflict = pullRequestMergeConflict
            self.pullRequestReviewSubmitted = pullRequestReviewSubmitted
            self.pullRequestReviewRequested = pullRequestReviewRequested
            self.issueClosed = issueClosed
            self.issueReopened = issueReopened
            self.pullRequestClosed = pullRequestClosed
            self.pullRequestReopened = pullRequestReopened
            self.pullRequestConvertedToDraft = pullRequestConvertedToDraft
            self.pullRequestReviewDismissed = pullRequestReviewDismissed
            self.pullRequestReviewThreadResolved = pullRequestReviewThreadResolved
            self.pullRequestReviewThreadUnresolved = pullRequestReviewThreadUnresolved
            self.automationCompleted = automationCompleted
            self.automationFailed = automationFailed
            self.codeScanningAlert = codeScanningAlert
            self.secretScanningAlert = secretScanningAlert
            self.dependabotAlert = dependabotAlert
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}
