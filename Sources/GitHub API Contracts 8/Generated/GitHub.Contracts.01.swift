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
    public struct Automations: Automations.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: GitHubContracts8.Agents.Automations.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.Agents.Automations.Reply.ListHeaders, [GitHubContracts8.Agents.Automations.Reply.List]>
        }
    }
}

extension GitHubContracts8.Agents.Automations: HTTP.Interface {}

extension GitHubContracts8.Agents.Automations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/automations"
        HTTP.Query.form(GitHubContracts8.Agents.Automations.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts8.Agents.Automations.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHubContracts8.Agents.Automations.Reply.List].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts8.Agents.Automations.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHubContracts8.Agents.Automations.Reply.List].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts8.Agents.Automations {
    public enum Request {}
}

extension GitHubContracts8.Agents.Automations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var type: GitHubContracts8.Agents.Automations.Request.ListQuery.TypeValue?

        public init(page: Int64? = nil, perPage: Int64? = nil, type: GitHubContracts8.Agents.Automations.Request.ListQuery.TypeValue? = nil) {
            self.page = page
            self.perPage = perPage
            self.type = type
        }
    }
}

extension GitHubContracts8.Agents.Automations {
    public enum Reply {}
}

extension GitHubContracts8.Agents.Automations.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var repository: GitHubContracts8.Agents.Automations.Reply.List.Repository
        public var name: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: GitHubContracts8.Agents.Automations.Reply.List.CreatedBy
        public var tools: [Swift.String]?
        public var enabled: Bool?
        public var type: GitHubContracts8.Agents.Automations.Reply.List.TypeValue?
        public var requireActorWritePermission: Bool?
        public var model: Swift.String?
        public var reasoningEffort: Swift.String?
        public var triggers: GitHubContracts8.Agents.Automations.Reply.List.Triggers?

        public init(
            id: Swift.String,
            repository: GitHubContracts8.Agents.Automations.Reply.List.Repository,
            name: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: GitHubContracts8.Agents.Automations.Reply.List.CreatedBy,
            tools: [Swift.String]? = nil,
            enabled: Bool? = nil,
            type: GitHubContracts8.Agents.Automations.Reply.List.TypeValue? = nil,
            requireActorWritePermission: Bool? = nil,
            model: Swift.String? = nil,
            reasoningEffort: Swift.String? = nil,
            triggers: GitHubContracts8.Agents.Automations.Reply.List.Triggers? = nil
        ) {
            self.id = id
            self.repository = repository
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.createdBy = createdBy
            self.tools = tools
            self.enabled = enabled
            self.type = type
            self.requireActorWritePermission = requireActorWritePermission
            self.model = model
            self.reasoningEffort = reasoningEffort
            self.triggers = triggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Request.ListQuery.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts8.Agents.Automations.Request.ListQuery {
    public enum TypeValue: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case personal
        case shared
    }
}

extension GitHubContracts8.Agents.Automations.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts8.Agents.Automations.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.TypeValue {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.Interval.Cadence {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.Interval.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.Interval {
    public enum Cadence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hourly
        case daily
        case weekly
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.Interval {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueOpened.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueLabeled.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueLabeled {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.WorkflowRun.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.WorkflowRun {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestOpened.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestSynchronize.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestSynchronize {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestMerged.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestMerged {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueComment.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestComment.CommentTypes {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestComment.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestComment {
    public enum CommentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timelineComment
        case reviewComment
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionOpened.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionUpdated.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionUpdated {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionComment.CommentTypes {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionComment.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionComment {
    public enum CommentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comment
        case reply
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueAssigned.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueAssigned {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestAssigned.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestAssigned {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.SubIssueAdded.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.SubIssueAdded {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReadyForReview.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReadyForReview {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestLabeled.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestLabeled {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestMergeConflict.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestMergeConflict {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewSubmitted.States {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewSubmitted.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewSubmitted {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case changesRequested
        case commented
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewSubmitted {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewRequested.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewRequested {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueClosed.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueClosed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueReopened.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueReopened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestClosed.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestClosed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReopened.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReopened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestConvertedToDraft.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestConvertedToDraft {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewDismissed.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewDismissed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewThreadResolved.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewThreadResolved {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewThreadUnresolved.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewThreadUnresolved {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.AutomationCompleted.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.AutomationCompleted {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.AutomationFailed.Reasons {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.AutomationFailed.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.AutomationFailed {
    public enum Reasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reported
        case crashed
        case timedOut
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.AutomationFailed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.CodeScanningAlert.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.CodeScanningAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.SecretScanningAlert.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.SecretScanningAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.DependabotAlert.WriteScope {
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers.DependabotAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Interval: Hashable, Sendable, JSON.Coded {
        public var cadence: [GitHubContracts8.Agents.Automations.Reply.List.Triggers.Interval.Cadence]
        public var hourUtc: Int64?
        public var dayOfWeek: Int64?
        public var minuteUtc: Int64?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.Interval.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            cadence: [GitHubContracts8.Agents.Automations.Reply.List.Triggers.Interval.Cadence],
            hourUtc: Int64? = nil,
            dayOfWeek: Int64? = nil,
            minuteUtc: Int64? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.Interval.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueOpened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueOpened.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueLabeled: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var labels: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueLabeled.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            labels: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueLabeled.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.labels = labels
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRun: Hashable, Sendable, JSON.Coded {
        public var workflows: [Swift.String]
        public var conclusions: [Swift.String]
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.WorkflowRun.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            workflows: [Swift.String],
            conclusions: [Swift.String],
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.WorkflowRun.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestOpened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestSynchronize: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestSynchronize.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestSynchronize.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMerged: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestMerged.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestMerged.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueComment: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestComment: Hashable, Sendable, JSON.Coded {
        public var commentTypes: [GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestComment.CommentTypes]
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            commentTypes: [GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestComment.CommentTypes],
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestComment.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionOpened: Hashable, Sendable, JSON.Coded {
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionUpdated: Hashable, Sendable, JSON.Coded {
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionUpdated.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionUpdated.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionComment: Hashable, Sendable, JSON.Coded {
        public var commentTypes: [GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionComment.CommentTypes]?
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            commentTypes: [GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionComment.CommentTypes]? = nil,
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionComment.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueAssigned: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var assignees: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueAssigned.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            assignees: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueAssigned.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.assignees = assignees
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestAssigned: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var assignees: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestAssigned.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            assignees: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestAssigned.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubIssueAdded: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.SubIssueAdded.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.SubIssueAdded.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReadyForReview: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReadyForReview.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReadyForReview.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestLabeled: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var labels: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestLabeled.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            labels: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestLabeled.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMergeConflict: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestMergeConflict.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestMergeConflict.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewSubmitted: Hashable, Sendable, JSON.Coded {
        public var states: [GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewSubmitted.States]
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewSubmitted.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            states: [GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewSubmitted.States],
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewSubmitted.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewRequested: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewRequested.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewRequested.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueClosed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueClosed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueClosed.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueReopened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueReopened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(query: Swift.String? = nil, writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueReopened.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestClosed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestClosed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestClosed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReopened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReopened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReopened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestConvertedToDraft: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestConvertedToDraft.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestConvertedToDraft.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewDismissed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewDismissed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewDismissed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewThreadResolved: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewThreadResolved.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewThreadResolved.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewThreadUnresolved: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewThreadUnresolved.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewThreadUnresolved.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationCompleted: Hashable, Sendable, JSON.Coded {
        public var automationIds: [Swift.String]
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.AutomationCompleted.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(automationIds: [Swift.String], writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.AutomationCompleted.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.automationIds = automationIds
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationFailed: Hashable, Sendable, JSON.Coded {
        public var automationIds: [Swift.String]
        public var reasons: [GitHubContracts8.Agents.Automations.Reply.List.Triggers.AutomationFailed.Reasons]?
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.AutomationFailed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            automationIds: [Swift.String],
            reasons: [GitHubContracts8.Agents.Automations.Reply.List.Triggers.AutomationFailed.Reasons]? = nil,
            writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.AutomationFailed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.automationIds = automationIds
            self.reasons = reasons
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.CodeScanningAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.CodeScanningAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.SecretScanningAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.SecretScanningAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependabotAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.DependabotAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(writeScope: GitHubContracts8.Agents.Automations.Reply.List.Triggers.DependabotAlert.WriteScope? = nil, allowCopilotTriggers: Bool? = nil) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repository: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var owner: Swift.String
        public var name: Swift.String

        public init(id: Int64, owner: Swift.String, name: Swift.String) {
            self.id = id
            self.owner = owner
            self.name = name
        }
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case personal
        case shared
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Automations.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Triggers: Hashable, Sendable, JSON.Coded {
        public var interval: GitHubContracts8.Agents.Automations.Reply.List.Triggers.Interval?
        public var issueOpened: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueOpened?
        public var issueLabeled: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueLabeled?
        public var workflowRun: GitHubContracts8.Agents.Automations.Reply.List.Triggers.WorkflowRun?
        public var pullRequestOpened: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestOpened?
        public var pullRequestSynchronize: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestSynchronize?
        public var pullRequestMerged: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestMerged?
        public var issueComment: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueComment?
        public var pullRequestComment: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestComment?
        public var discussionOpened: GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionOpened?
        public var discussionUpdated: GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionUpdated?
        public var discussionComment: GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionComment?
        public var issueAssigned: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueAssigned?
        public var pullRequestAssigned: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestAssigned?
        public var subIssueAdded: GitHubContracts8.Agents.Automations.Reply.List.Triggers.SubIssueAdded?
        public var pullRequestReadyForReview: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReadyForReview?
        public var pullRequestLabeled: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestLabeled?
        public var pullRequestMergeConflict: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestMergeConflict?
        public var pullRequestReviewSubmitted: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewSubmitted?
        public var pullRequestReviewRequested: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewRequested?
        public var issueClosed: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueClosed?
        public var issueReopened: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueReopened?
        public var pullRequestClosed: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestClosed?
        public var pullRequestReopened: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReopened?
        public var pullRequestConvertedToDraft: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestConvertedToDraft?
        public var pullRequestReviewDismissed: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewDismissed?
        public var pullRequestReviewThreadResolved: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewThreadResolved?
        public var pullRequestReviewThreadUnresolved: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewThreadUnresolved?
        public var automationCompleted: GitHubContracts8.Agents.Automations.Reply.List.Triggers.AutomationCompleted?
        public var automationFailed: GitHubContracts8.Agents.Automations.Reply.List.Triggers.AutomationFailed?
        public var codeScanningAlert: GitHubContracts8.Agents.Automations.Reply.List.Triggers.CodeScanningAlert?
        public var secretScanningAlert: GitHubContracts8.Agents.Automations.Reply.List.Triggers.SecretScanningAlert?
        public var dependabotAlert: GitHubContracts8.Agents.Automations.Reply.List.Triggers.DependabotAlert?

        public init(
            interval: GitHubContracts8.Agents.Automations.Reply.List.Triggers.Interval? = nil,
            issueOpened: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueOpened? = nil,
            issueLabeled: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueLabeled? = nil,
            workflowRun: GitHubContracts8.Agents.Automations.Reply.List.Triggers.WorkflowRun? = nil,
            pullRequestOpened: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestOpened? = nil,
            pullRequestSynchronize: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestSynchronize? = nil,
            pullRequestMerged: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestMerged? = nil,
            issueComment: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueComment? = nil,
            pullRequestComment: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestComment? = nil,
            discussionOpened: GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionOpened? = nil,
            discussionUpdated: GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionUpdated? = nil,
            discussionComment: GitHubContracts8.Agents.Automations.Reply.List.Triggers.DiscussionComment? = nil,
            issueAssigned: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueAssigned? = nil,
            pullRequestAssigned: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestAssigned? = nil,
            subIssueAdded: GitHubContracts8.Agents.Automations.Reply.List.Triggers.SubIssueAdded? = nil,
            pullRequestReadyForReview: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReadyForReview? = nil,
            pullRequestLabeled: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestLabeled? = nil,
            pullRequestMergeConflict: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestMergeConflict? = nil,
            pullRequestReviewSubmitted: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewSubmitted? = nil,
            pullRequestReviewRequested: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewRequested? = nil,
            issueClosed: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueClosed? = nil,
            issueReopened: GitHubContracts8.Agents.Automations.Reply.List.Triggers.IssueReopened? = nil,
            pullRequestClosed: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestClosed? = nil,
            pullRequestReopened: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReopened? = nil,
            pullRequestConvertedToDraft: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestConvertedToDraft? = nil,
            pullRequestReviewDismissed: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewDismissed? = nil,
            pullRequestReviewThreadResolved: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewThreadResolved? = nil,
            pullRequestReviewThreadUnresolved: GitHubContracts8.Agents.Automations.Reply.List.Triggers.PullRequestReviewThreadUnresolved? = nil,
            automationCompleted: GitHubContracts8.Agents.Automations.Reply.List.Triggers.AutomationCompleted? = nil,
            automationFailed: GitHubContracts8.Agents.Automations.Reply.List.Triggers.AutomationFailed? = nil,
            codeScanningAlert: GitHubContracts8.Agents.Automations.Reply.List.Triggers.CodeScanningAlert? = nil,
            secretScanningAlert: GitHubContracts8.Agents.Automations.Reply.List.Triggers.SecretScanningAlert? = nil,
            dependabotAlert: GitHubContracts8.Agents.Automations.Reply.List.Triggers.DependabotAlert? = nil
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

extension GitHubContracts8.Agents.Automations.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}
