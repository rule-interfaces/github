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
    public struct Revisions: Revisions.Interface, Sendable {
        public protocol Interface {
            func get(
                owner: Swift.String,
                repo: Swift.String,
                automationId: Swift.String,
                _ query: GitHubContracts8.Agents.Repos.Automations.Revisions.Request.GetOwnerRepoAutomationIdQuery
            ) async throws(GitHub.Failure)
                -> HTTP.Reply.Message<
                    GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQueryHeaders,
                    GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery
                >
            func get(
                owner: Swift.String,
                repo: Swift.String,
                automationId: Swift.String,
                revisionId: Swift.String
            ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions: HTTP.Interface {}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.GetOwnerRepoAutomationIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/repos"
        \.owner
        \.repo
        "automations"
        \.automationId
        "revisions"
        HTTP.Query.form(GitHubContracts8.Agents.Repos.Automations.Revisions.Request.GetOwnerRepoAutomationIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQueryHeaders>,
                HTTP.Reply.JSON<GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQueryHeaders.self),
                HTTP.Reply.JSON(GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.coder)
            ),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.GetOwnerRepoAutomationIdRevisionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/repos"
        \.owner
        \.repo
        "automations"
        \.automationId
        "revisions"
        \.revisionId
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions {
    public enum Request {}
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetOwnerRepoAutomationIdQuery: Hashable, Sendable, Form.Coded {
        public var cursor: Swift.String?
        public var perPage: Int64?

        public init(cursor: Swift.String? = nil, perPage: Int64? = nil) {
            self.cursor = cursor
            self.perPage = perPage
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions {
    public enum Reply {}
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply {
    public struct GetOwnerRepoAutomationIdQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOwnerRepoAutomationIdQuery: Hashable, Sendable, JSON.Coded {
        public var revisions: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions]

        public init(revisions: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions]) {
            self.revisions = revisions
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOwnerRepoAutomationIdRevisionId: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var automationId: Swift.String
        public var revisionNumber: Int64
        public var changeType: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.ChangeType
        public var changedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var creator: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Creator?
        public var editor: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Editor?
        public var editorType: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.EditorType?
        public var restoredFromRevisionId: Swift.String?
        public var snapshot: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot?

        public init(
            id: Swift.String,
            automationId: Swift.String,
            revisionNumber: Int64,
            changeType: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.ChangeType,
            changedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            creator: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Creator? = nil,
            editor: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Editor? = nil,
            editorType: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.EditorType? = nil,
            restoredFromRevisionId: Swift.String? = nil,
            snapshot: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot? = nil
        ) {
            self.id = id
            self.automationId = automationId
            self.revisionNumber = revisionNumber
            self.changeType = changeType
            self.changedAt = changedAt
            self.creator = creator
            self.editor = editor
            self.editorType = editorType
            self.restoredFromRevisionId = restoredFromRevisionId
            self.snapshot = snapshot
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQueryHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.ChangeType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "created": .created
            case "edited": .edited
            case "enabled": .enabled
            case "disabled": .disabled
            case "deleted": .deleted
            case "rolled_back": .rolledBack
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .created: "created"
        case .edited: "edited"
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .deleted: "deleted"
        case .rolledBack: "rolled_back"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.EditorType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "user": .user
            case "system": .system
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .user: "user"
        case .system: "system"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.TypeValue {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.Interval.Cadence {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.Interval.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.Interval {
    public enum Cadence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hourly
        case daily
        case weekly
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.Interval {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueOpened.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueLabeled.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueLabeled {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.WorkflowRun.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.WorkflowRun {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestOpened.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestSynchronize.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestSynchronize {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestMerged.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestMerged {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueComment.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestComment.CommentTypes {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestComment.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestComment {
    public enum CommentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timelineComment
        case reviewComment
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionOpened.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionUpdated.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionUpdated {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionComment.CommentTypes {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionComment.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionComment {
    public enum CommentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comment
        case reply
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueAssigned.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueAssigned {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestAssigned.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestAssigned {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.SubIssueAdded.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.SubIssueAdded {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReadyForReview.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReadyForReview {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestLabeled.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestLabeled {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestMergeConflict.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestMergeConflict {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewSubmitted.States {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewSubmitted.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewSubmitted {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case changesRequested
        case commented
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewSubmitted {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewRequested.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewRequested {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueClosed.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueClosed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueReopened.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueReopened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestClosed.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestClosed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReopened.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReopened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestConvertedToDraft.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestConvertedToDraft {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewDismissed.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewDismissed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewThreadResolved.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewThreadResolved {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewThreadUnresolved.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewThreadUnresolved {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.AutomationCompleted.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.AutomationCompleted {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.AutomationFailed.Reasons {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.AutomationFailed.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.AutomationFailed {
    public enum Reasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reported
        case crashed
        case timedOut
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.AutomationFailed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.CodeScanningAlert.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.CodeScanningAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.SecretScanningAlert.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.SecretScanningAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DependabotAlert.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DependabotAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Interval: Hashable, Sendable, JSON.Coded {
        public var cadence: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.Interval.Cadence]
        public var hourUtc: Int64?
        public var dayOfWeek: Int64?
        public var minuteUtc: Int64?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.Interval.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            cadence: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.Interval.Cadence],
            hourUtc: Int64? = nil,
            dayOfWeek: Int64? = nil,
            minuteUtc: Int64? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.Interval.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueOpened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueLabeled: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var labels: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueLabeled.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            labels: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueLabeled.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.labels = labels
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRun: Hashable, Sendable, JSON.Coded {
        public var workflows: [Swift.String]
        public var conclusions: [Swift.String]
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.WorkflowRun.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            workflows: [Swift.String],
            conclusions: [Swift.String],
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.WorkflowRun.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestOpened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestSynchronize: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestSynchronize.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestSynchronize.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMerged: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestMerged.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestMerged.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueComment: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestComment: Hashable, Sendable, JSON.Coded {
        public var commentTypes: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestComment.CommentTypes]
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            commentTypes: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestComment.CommentTypes],
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestComment.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionOpened: Hashable, Sendable, JSON.Coded {
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionUpdated: Hashable, Sendable, JSON.Coded {
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionUpdated.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionUpdated.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionComment: Hashable, Sendable, JSON.Coded {
        public var commentTypes: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionComment.CommentTypes]?
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            commentTypes: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionComment.CommentTypes]? = nil,
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionComment.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueAssigned: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var assignees: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueAssigned.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            assignees: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueAssigned.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.assignees = assignees
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestAssigned: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var assignees: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestAssigned.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            assignees: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestAssigned.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubIssueAdded: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.SubIssueAdded.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.SubIssueAdded.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReadyForReview: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReadyForReview.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReadyForReview.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestLabeled: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var labels: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestLabeled.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            labels: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestLabeled.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMergeConflict: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestMergeConflict.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestMergeConflict.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewSubmitted: Hashable, Sendable, JSON.Coded {
        public var states: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewSubmitted.States]
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewSubmitted.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            states: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewSubmitted.States],
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewSubmitted.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewRequested: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewRequested.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewRequested.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueClosed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueClosed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueClosed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueReopened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueReopened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueReopened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestClosed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestClosed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestClosed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReopened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReopened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReopened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestConvertedToDraft: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestConvertedToDraft.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestConvertedToDraft.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewDismissed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewDismissed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewDismissed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewThreadResolved: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewThreadResolved.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewThreadResolved.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewThreadUnresolved: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewThreadUnresolved.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewThreadUnresolved.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationCompleted: Hashable, Sendable, JSON.Coded {
        public var automationIds: [Swift.String]
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.AutomationCompleted.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            automationIds: [Swift.String],
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.AutomationCompleted.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.automationIds = automationIds
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationFailed: Hashable, Sendable, JSON.Coded {
        public var automationIds: [Swift.String]
        public var reasons: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.AutomationFailed.Reasons]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.AutomationFailed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            automationIds: [Swift.String],
            reasons: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.AutomationFailed.Reasons]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.AutomationFailed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.automationIds = automationIds
            self.reasons = reasons
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.CodeScanningAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.CodeScanningAlert.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.SecretScanningAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.SecretScanningAlert.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependabotAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DependabotAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DependabotAlert.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case personal
        case shared
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Triggers: Hashable, Sendable, JSON.Coded {
        public var interval: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.Interval?
        public var issueOpened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueOpened?
        public var issueLabeled: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueLabeled?
        public var workflowRun: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.WorkflowRun?
        public var pullRequestOpened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestOpened?
        public var pullRequestSynchronize: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestSynchronize?
        public var pullRequestMerged: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestMerged?
        public var issueComment: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueComment?
        public var pullRequestComment: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestComment?
        public var discussionOpened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionOpened?
        public var discussionUpdated: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionUpdated?
        public var discussionComment: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionComment?
        public var issueAssigned: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueAssigned?
        public var pullRequestAssigned: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestAssigned?
        public var subIssueAdded: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.SubIssueAdded?
        public var pullRequestReadyForReview: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReadyForReview?
        public var pullRequestLabeled: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestLabeled?
        public var pullRequestMergeConflict: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestMergeConflict?
        public var pullRequestReviewSubmitted: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewSubmitted?
        public var pullRequestReviewRequested: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewRequested?
        public var issueClosed: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueClosed?
        public var issueReopened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueReopened?
        public var pullRequestClosed: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestClosed?
        public var pullRequestReopened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReopened?
        public var pullRequestConvertedToDraft: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestConvertedToDraft?
        public var pullRequestReviewDismissed: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewDismissed?
        public var pullRequestReviewThreadResolved: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewThreadResolved?
        public var pullRequestReviewThreadUnresolved:
            GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewThreadUnresolved?
        public var automationCompleted: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.AutomationCompleted?
        public var automationFailed: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.AutomationFailed?
        public var codeScanningAlert: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.CodeScanningAlert?
        public var secretScanningAlert: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.SecretScanningAlert?
        public var dependabotAlert: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DependabotAlert?

        public init(
            interval: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.Interval? = nil,
            issueOpened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueOpened? = nil,
            issueLabeled: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueLabeled? = nil,
            workflowRun: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.WorkflowRun? = nil,
            pullRequestOpened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestOpened? = nil,
            pullRequestSynchronize: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestSynchronize? = nil,
            pullRequestMerged: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestMerged? = nil,
            issueComment: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueComment? = nil,
            pullRequestComment: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestComment? = nil,
            discussionOpened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionOpened? = nil,
            discussionUpdated: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionUpdated? = nil,
            discussionComment: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DiscussionComment? = nil,
            issueAssigned: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueAssigned? = nil,
            pullRequestAssigned: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestAssigned? = nil,
            subIssueAdded: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.SubIssueAdded? = nil,
            pullRequestReadyForReview: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReadyForReview? = nil,
            pullRequestLabeled: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestLabeled? = nil,
            pullRequestMergeConflict: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestMergeConflict? = nil,
            pullRequestReviewSubmitted: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewSubmitted? = nil,
            pullRequestReviewRequested: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewRequested? = nil,
            issueClosed: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueClosed? = nil,
            issueReopened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.IssueReopened? = nil,
            pullRequestClosed: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestClosed? = nil,
            pullRequestReopened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReopened? = nil,
            pullRequestConvertedToDraft: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestConvertedToDraft? = nil,
            pullRequestReviewDismissed: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewDismissed? = nil,
            pullRequestReviewThreadResolved: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewThreadResolved? = nil,
            pullRequestReviewThreadUnresolved:
                GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.PullRequestReviewThreadUnresolved? = nil,
            automationCompleted: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.AutomationCompleted? = nil,
            automationFailed: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.AutomationFailed? = nil,
            codeScanningAlert: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.CodeScanningAlert? = nil,
            secretScanningAlert: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.SecretScanningAlert? = nil,
            dependabotAlert: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers.DependabotAlert? = nil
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions {
    public enum ChangeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case edited
        case enabled
        case disabled
        case deleted
        case rolledBack
        case unknown
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Editor: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions {
    public enum EditorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case system
        case unknown
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snapshot: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var name: Swift.String
        public var prompt: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.CreatedBy
        public var enabled: Bool?
        public var type: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.TypeValue?
        public var requireActorWritePermission: Bool?
        public var triggers: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers?
        public var tools: [Swift.String]?
        public var model: Swift.String?
        public var reasoningEffort: Swift.String?

        public init(
            id: Swift.String,
            name: Swift.String,
            prompt: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.CreatedBy,
            enabled: Bool? = nil,
            type: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.TypeValue? = nil,
            requireActorWritePermission: Bool? = nil,
            triggers: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot.Triggers? = nil,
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
            self.enabled = enabled
            self.type = type
            self.requireActorWritePermission = requireActorWritePermission
            self.triggers = triggers
            self.tools = tools
            self.model = model
            self.reasoningEffort = reasoningEffort
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revisions: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var automationId: Swift.String
        public var revisionNumber: Int64
        public var changeType: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.ChangeType
        public var changedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var creator: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Creator?
        public var editor: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Editor?
        public var editorType: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.EditorType?
        public var restoredFromRevisionId: Swift.String?
        public var snapshot: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot?

        public init(
            id: Swift.String,
            automationId: Swift.String,
            revisionNumber: Int64,
            changeType: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.ChangeType,
            changedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            creator: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Creator? = nil,
            editor: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Editor? = nil,
            editorType: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.EditorType? = nil,
            restoredFromRevisionId: Swift.String? = nil,
            snapshot: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery.Revisions.Snapshot? = nil
        ) {
            self.id = id
            self.automationId = automationId
            self.revisionNumber = revisionNumber
            self.changeType = changeType
            self.changedAt = changedAt
            self.creator = creator
            self.editor = editor
            self.editorType = editorType
            self.restoredFromRevisionId = restoredFromRevisionId
            self.snapshot = snapshot
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.ChangeType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "created": .created
            case "edited": .edited
            case "enabled": .enabled
            case "disabled": .disabled
            case "deleted": .deleted
            case "rolled_back": .rolledBack
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .created: "created"
        case .edited: "edited"
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .deleted: "deleted"
        case .rolledBack: "rolled_back"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.EditorType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "user": .user
            case "system": .system
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .user: "user"
        case .system: "system"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.TypeValue {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.Interval.Cadence {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.Interval.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.Interval {
    public enum Cadence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hourly
        case daily
        case weekly
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.Interval {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueOpened.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueLabeled.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueLabeled {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.WorkflowRun.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.WorkflowRun {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestOpened.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestSynchronize.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestSynchronize {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestMerged.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestMerged {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueComment.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestComment.CommentTypes {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestComment.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestComment {
    public enum CommentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timelineComment
        case reviewComment
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionOpened.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionOpened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionUpdated.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionUpdated {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionComment.CommentTypes {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionComment.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionComment {
    public enum CommentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comment
        case reply
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionComment {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueAssigned.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueAssigned {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestAssigned.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestAssigned {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.SubIssueAdded.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.SubIssueAdded {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReadyForReview.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReadyForReview {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestLabeled.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestLabeled {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestMergeConflict.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestMergeConflict {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewSubmitted.States {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewSubmitted.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewSubmitted {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case changesRequested
        case commented
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewSubmitted {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewRequested.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewRequested {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueClosed.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueClosed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueReopened.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueReopened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestClosed.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestClosed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReopened.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReopened {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestConvertedToDraft.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestConvertedToDraft {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewDismissed.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewDismissed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewThreadResolved.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewThreadResolved {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewThreadUnresolved.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewThreadUnresolved {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.AutomationCompleted.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.AutomationCompleted {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.AutomationFailed.Reasons {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.AutomationFailed.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.AutomationFailed {
    public enum Reasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reported
        case crashed
        case timedOut
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.AutomationFailed {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.CodeScanningAlert.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.CodeScanningAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.SecretScanningAlert.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.SecretScanningAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DependabotAlert.WriteScope {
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DependabotAlert {
    public enum WriteScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case repository
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Interval: Hashable, Sendable, JSON.Coded {
        public var cadence: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.Interval.Cadence]
        public var hourUtc: Int64?
        public var dayOfWeek: Int64?
        public var minuteUtc: Int64?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.Interval.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            cadence: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.Interval.Cadence],
            hourUtc: Int64? = nil,
            dayOfWeek: Int64? = nil,
            minuteUtc: Int64? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.Interval.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueOpened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueLabeled: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var labels: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueLabeled.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            labels: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueLabeled.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.labels = labels
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRun: Hashable, Sendable, JSON.Coded {
        public var workflows: [Swift.String]
        public var conclusions: [Swift.String]
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.WorkflowRun.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            workflows: [Swift.String],
            conclusions: [Swift.String],
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.WorkflowRun.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestOpened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestSynchronize: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestSynchronize.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestSynchronize.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMerged: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestMerged.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestMerged.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueComment: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueComment.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestComment: Hashable, Sendable, JSON.Coded {
        public var commentTypes: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestComment.CommentTypes]
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            commentTypes: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestComment.CommentTypes],
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestComment.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionOpened: Hashable, Sendable, JSON.Coded {
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionOpened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionOpened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionUpdated: Hashable, Sendable, JSON.Coded {
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionUpdated.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionUpdated.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.categories = categories
            self.bodySubstring = bodySubstring
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscussionComment: Hashable, Sendable, JSON.Coded {
        public var commentTypes: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionComment.CommentTypes]?
        public var categories: [Swift.String]?
        public var bodySubstring: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionComment.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            commentTypes: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionComment.CommentTypes]? = nil,
            categories: [Swift.String]? = nil,
            bodySubstring: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionComment.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueAssigned: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var assignees: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueAssigned.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            assignees: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueAssigned.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.assignees = assignees
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestAssigned: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var assignees: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestAssigned.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            assignees: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestAssigned.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubIssueAdded: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.SubIssueAdded.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.SubIssueAdded.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReadyForReview: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReadyForReview.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReadyForReview.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestLabeled: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var labels: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestLabeled.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            labels: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestLabeled.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMergeConflict: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestMergeConflict.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestMergeConflict.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewSubmitted: Hashable, Sendable, JSON.Coded {
        public var states: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewSubmitted.States]
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewSubmitted.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            states: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewSubmitted.States],
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewSubmitted.WriteScope? = nil,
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewRequested: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewRequested.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewRequested.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueClosed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueClosed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueClosed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueReopened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueReopened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueReopened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestClosed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestClosed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestClosed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReopened: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReopened.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReopened.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestConvertedToDraft: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestConvertedToDraft.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestConvertedToDraft.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewDismissed: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewDismissed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewDismissed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewThreadResolved: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewThreadResolved.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewThreadResolved.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewThreadUnresolved: Hashable, Sendable, JSON.Coded {
        public var query: Swift.String?
        public var paths: [Swift.String]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewThreadUnresolved.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            query: Swift.String? = nil,
            paths: [Swift.String]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewThreadUnresolved.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.query = query
            self.paths = paths
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationCompleted: Hashable, Sendable, JSON.Coded {
        public var automationIds: [Swift.String]
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.AutomationCompleted.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            automationIds: [Swift.String],
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.AutomationCompleted.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.automationIds = automationIds
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationFailed: Hashable, Sendable, JSON.Coded {
        public var automationIds: [Swift.String]
        public var reasons: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.AutomationFailed.Reasons]?
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.AutomationFailed.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            automationIds: [Swift.String],
            reasons: [GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.AutomationFailed.Reasons]? = nil,
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.AutomationFailed.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.automationIds = automationIds
            self.reasons = reasons
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.CodeScanningAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.CodeScanningAlert.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.SecretScanningAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.SecretScanningAlert.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependabotAlert: Hashable, Sendable, JSON.Coded {
        public var writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DependabotAlert.WriteScope?
        public var allowCopilotTriggers: Bool?

        public init(
            writeScope: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DependabotAlert.WriteScope? = nil,
            allowCopilotTriggers: Bool? = nil
        ) {
            self.writeScope = writeScope
            self.allowCopilotTriggers = allowCopilotTriggers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case personal
        case shared
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Triggers: Hashable, Sendable, JSON.Coded {
        public var interval: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.Interval?
        public var issueOpened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueOpened?
        public var issueLabeled: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueLabeled?
        public var workflowRun: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.WorkflowRun?
        public var pullRequestOpened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestOpened?
        public var pullRequestSynchronize: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestSynchronize?
        public var pullRequestMerged: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestMerged?
        public var issueComment: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueComment?
        public var pullRequestComment: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestComment?
        public var discussionOpened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionOpened?
        public var discussionUpdated: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionUpdated?
        public var discussionComment: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionComment?
        public var issueAssigned: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueAssigned?
        public var pullRequestAssigned: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestAssigned?
        public var subIssueAdded: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.SubIssueAdded?
        public var pullRequestReadyForReview: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReadyForReview?
        public var pullRequestLabeled: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestLabeled?
        public var pullRequestMergeConflict: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestMergeConflict?
        public var pullRequestReviewSubmitted: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewSubmitted?
        public var pullRequestReviewRequested: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewRequested?
        public var issueClosed: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueClosed?
        public var issueReopened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueReopened?
        public var pullRequestClosed: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestClosed?
        public var pullRequestReopened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReopened?
        public var pullRequestConvertedToDraft: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestConvertedToDraft?
        public var pullRequestReviewDismissed: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewDismissed?
        public var pullRequestReviewThreadResolved: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewThreadResolved?
        public var pullRequestReviewThreadUnresolved: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewThreadUnresolved?
        public var automationCompleted: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.AutomationCompleted?
        public var automationFailed: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.AutomationFailed?
        public var codeScanningAlert: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.CodeScanningAlert?
        public var secretScanningAlert: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.SecretScanningAlert?
        public var dependabotAlert: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DependabotAlert?

        public init(
            interval: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.Interval? = nil,
            issueOpened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueOpened? = nil,
            issueLabeled: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueLabeled? = nil,
            workflowRun: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.WorkflowRun? = nil,
            pullRequestOpened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestOpened? = nil,
            pullRequestSynchronize: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestSynchronize? = nil,
            pullRequestMerged: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestMerged? = nil,
            issueComment: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueComment? = nil,
            pullRequestComment: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestComment? = nil,
            discussionOpened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionOpened? = nil,
            discussionUpdated: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionUpdated? = nil,
            discussionComment: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DiscussionComment? = nil,
            issueAssigned: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueAssigned? = nil,
            pullRequestAssigned: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestAssigned? = nil,
            subIssueAdded: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.SubIssueAdded? = nil,
            pullRequestReadyForReview: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReadyForReview? = nil,
            pullRequestLabeled: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestLabeled? = nil,
            pullRequestMergeConflict: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestMergeConflict? = nil,
            pullRequestReviewSubmitted: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewSubmitted? = nil,
            pullRequestReviewRequested: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewRequested? = nil,
            issueClosed: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueClosed? = nil,
            issueReopened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.IssueReopened? = nil,
            pullRequestClosed: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestClosed? = nil,
            pullRequestReopened: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReopened? = nil,
            pullRequestConvertedToDraft: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestConvertedToDraft? = nil,
            pullRequestReviewDismissed: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewDismissed? = nil,
            pullRequestReviewThreadResolved: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewThreadResolved? = nil,
            pullRequestReviewThreadUnresolved: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.PullRequestReviewThreadUnresolved? = nil,
            automationCompleted: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.AutomationCompleted? = nil,
            automationFailed: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.AutomationFailed? = nil,
            codeScanningAlert: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.CodeScanningAlert? = nil,
            secretScanningAlert: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.SecretScanningAlert? = nil,
            dependabotAlert: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers.DependabotAlert? = nil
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

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId {
    public enum ChangeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case edited
        case enabled
        case disabled
        case deleted
        case rolledBack
        case unknown
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Editor: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId {
    public enum EditorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case system
        case unknown
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snapshot: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var name: Swift.String
        public var prompt: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.CreatedBy
        public var enabled: Bool?
        public var type: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.TypeValue?
        public var requireActorWritePermission: Bool?
        public var triggers: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers?
        public var tools: [Swift.String]?
        public var model: Swift.String?
        public var reasoningEffort: Swift.String?

        public init(
            id: Swift.String,
            name: Swift.String,
            prompt: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.CreatedBy,
            enabled: Bool? = nil,
            type: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.TypeValue? = nil,
            requireActorWritePermission: Bool? = nil,
            triggers: GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId.Snapshot.Triggers? = nil,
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
            self.enabled = enabled
            self.type = type
            self.requireActorWritePermission = requireActorWritePermission
            self.triggers = triggers
            self.tools = tools
            self.model = model
            self.reasoningEffort = reasoningEffort
        }
    }
}
