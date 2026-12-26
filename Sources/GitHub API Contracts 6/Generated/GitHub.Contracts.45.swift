public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHubContracts6.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issues: Issues.Interface, Sendable {
        public protocol Interface {
            var comments: GitHubContracts6.Repos.Issues.Comments { get }
            var events: GitHubContracts6.Repos.Issues.Events { get }
            var artifacts: GitHubContracts6.Repos.Issues.Artifacts { get }
            var assignees: GitHubContracts6.Repos.Issues.Assignees { get }
            var dependencies: GitHubContracts6.Repos.Issues.Dependencies { get }
            var issueFieldValues: GitHubContracts6.Repos.Issues.IssueFieldValues { get }
            var labels: GitHubContracts6.Repos.Issues.Labels { get }
            var lock: GitHubContracts6.Repos.Issues.Lock { get }
            var parent: GitHubContracts6.Repos.Issues.Parent { get }
            var reactions: GitHubContracts6.Repos.Issues.Reactions { get }
            var relatesTo: GitHubContracts6.Repos.Issues.RelatesTo { get }
            var subIssue: GitHubContracts6.Repos.Issues.SubIssue { get }
            var subIssues: GitHubContracts6.Repos.Issues.SubIssues { get }
            var suggestions: GitHubContracts6.Repos.Issues.Suggestions { get }
            var timeline: GitHubContracts6.Repos.Issues.Timeline { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts6.Repos.Issues.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Reply.ListHeaders, [GitHub.Issue]>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts6.Repos.Issues.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Reply.CreateHeaders, GitHub.Issue>
            func get(owner: Swift.String, repo: Swift.String, issueNumber: Int64) async throws(GitHub.Failure) -> GitHub.Issue
            func update(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                _ request: GitHubContracts6.Repos.Issues.Request.Update
            ) async throws(GitHub.Failure) -> GitHubContracts6.Repos.Issues.Reply.Update
        }
    }
}

extension GitHubContracts6.Repos.Issues: HTTP.Interface {}

extension GitHubContracts6.Repos.Issues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "issues"
        HTTP.Query.form(GitHubContracts6.Repos.Issues.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Issues.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Issue].Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Issues.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Issue].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Issues.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "issues"
        HTTP.Body.json(GitHubContracts6.Repos.Issues.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Issues.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.Issue.Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Issues.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.Issue.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Issues.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/issues/comments", "repos/{}/{}/issues/events")
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
    }
}

extension GitHubContracts6.Repos.Issues.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        HTTP.Body.json(GitHubContracts6.Repos.Issues.Request.Update.self)
    }
}

extension GitHubContracts6.Repos.Issues {
    public enum Request {}
}

extension GitHubContracts6.Repos.Issues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var milestone: Swift.String?
        public var state: GitHubContracts6.Repos.Issues.Request.ListQuery.State?
        public var assignee: Swift.String?
        public var type: Swift.String?
        public var creator: Swift.String?
        public var mentioned: Swift.String?
        public var issueFieldValues: Swift.String?
        public var labels: Swift.String?
        public var sort: GitHubContracts6.Repos.Issues.Request.ListQuery.Sort?
        public var direction: GitHubContracts6.Repos.Issues.Request.ListQuery.Direction?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            milestone: Swift.String? = nil,
            state: GitHubContracts6.Repos.Issues.Request.ListQuery.State? = nil,
            assignee: Swift.String? = nil,
            type: Swift.String? = nil,
            creator: Swift.String? = nil,
            mentioned: Swift.String? = nil,
            issueFieldValues: Swift.String? = nil,
            labels: Swift.String? = nil,
            sort: GitHubContracts6.Repos.Issues.Request.ListQuery.Sort? = nil,
            direction: GitHubContracts6.Repos.Issues.Request.ListQuery.Direction? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.milestone = milestone
            self.state = state
            self.assignee = assignee
            self.type = type
            self.creator = creator
            self.mentioned = mentioned
            self.issueFieldValues = issueFieldValues
            self.labels = labels
            self.sort = sort
            self.direction = direction
            self.since = since
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts6.Repos.Issues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: GitHubContracts6.Repos.Issues.Request.Create.Title
        public var body: Swift.String?
        public var status: Swift.String?
        public var assignee: Swift.String?
        public var milestone: GitHubContracts6.Repos.Issues.Request.Create.Milestone?
        public var labels: [GitHubContracts6.Repos.Issues.Request.Create.Labels]?
        public var assignees: [Swift.String]?
        public var issueFieldValues: [GitHubContracts6.Repos.Issues.Request.Create.IssueFieldValues]?
        public var type: Swift.String?
        public var parentIssueId: Int64?

        public init(
            title: GitHubContracts6.Repos.Issues.Request.Create.Title,
            body: Swift.String? = nil,
            status: Swift.String? = nil,
            assignee: Swift.String? = nil,
            milestone: GitHubContracts6.Repos.Issues.Request.Create.Milestone? = nil,
            labels: [GitHubContracts6.Repos.Issues.Request.Create.Labels]? = nil,
            assignees: [Swift.String]? = nil,
            issueFieldValues: [GitHubContracts6.Repos.Issues.Request.Create.IssueFieldValues]? = nil,
            type: Swift.String? = nil,
            parentIssueId: Int64? = nil
        ) {
            self.title = title
            self.body = body
            self.status = status
            self.assignee = assignee
            self.milestone = milestone
            self.labels = labels
            self.assignees = assignees
            self.issueFieldValues = issueFieldValues
            self.type = type
            self.parentIssueId = parentIssueId
        }
    }
}

extension GitHubContracts6.Repos.Issues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: GitHubContracts6.Repos.Issues.Request.Update.Title?
        public var body: Swift.String?
        public var assignee: Swift.String?
        public var state: GitHubContracts6.Repos.Issues.Request.Update.State?
        public var status: Swift.String?
        public var stateReason: GitHubContracts6.Repos.Issues.Request.Update.StateReason?
        public var duplicateIssueId: Int64?
        public var milestone: GitHubContracts6.Repos.Issues.Request.Update.Milestone?
        public var labels: [GitHubContracts6.Repos.Issues.Request.Update.Labels]?
        public var assignees: [GitHubContracts6.Repos.Issues.Request.Update.Assignees]?
        public var issueFieldValues: [GitHubContracts6.Repos.Issues.Request.Update.IssueFieldValues]?
        public var type: GitHubContracts6.Repos.Issues.Request.Update.TypeValue?

        public init(
            title: GitHubContracts6.Repos.Issues.Request.Update.Title? = nil,
            body: Swift.String? = nil,
            assignee: Swift.String? = nil,
            state: GitHubContracts6.Repos.Issues.Request.Update.State? = nil,
            status: Swift.String? = nil,
            stateReason: GitHubContracts6.Repos.Issues.Request.Update.StateReason? = nil,
            duplicateIssueId: Int64? = nil,
            milestone: GitHubContracts6.Repos.Issues.Request.Update.Milestone? = nil,
            labels: [GitHubContracts6.Repos.Issues.Request.Update.Labels]? = nil,
            assignees: [GitHubContracts6.Repos.Issues.Request.Update.Assignees]? = nil,
            issueFieldValues: [GitHubContracts6.Repos.Issues.Request.Update.IssueFieldValues]? = nil,
            type: GitHubContracts6.Repos.Issues.Request.Update.TypeValue? = nil
        ) {
            self.title = title
            self.body = body
            self.assignee = assignee
            self.state = state
            self.status = status
            self.stateReason = stateReason
            self.duplicateIssueId = duplicateIssueId
            self.milestone = milestone
            self.labels = labels
            self.assignees = assignees
            self.issueFieldValues = issueFieldValues
            self.type = type
        }
    }
}

extension GitHubContracts6.Repos.Issues {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Issues.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var repositoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var labelsUrl: Swift.String
        public var commentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var eventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var number: Int64
        public var state: Swift.String
        public var title: Swift.String
        public var labels: [GitHubContracts6.Repos.Issues.Reply.Update.Labels]
        public var locked: Bool
        public var comments: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: GitHubContracts6.Repos.Issues.Reply.Update.Status?
        public var stateReason: GitHubContracts6.Repos.Issues.Reply.Update.StateReason?
        public var body: Swift.String?
        public var user: GitHub.NullableSimpleUser?
        public var assignee: GitHub.NullableSimpleUser?
        public var assignees: [GitHub.SimpleUser]?
        public var milestone: GitHub.NullableMilestone?
        public var activeLockReason: Swift.String?
        public var pullRequest: GitHubContracts6.Repos.Issues.Reply.Update.PullRequest?
        public var closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var draft: Bool?
        public var closedBy: GitHub.NullableSimpleUser?
        public var bodyHtml: Swift.String?
        public var bodyText: Swift.String?
        public var timelineUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var type: GitHub.IssueType?
        public var repository: GitHub.Repository?
        public var performedViaGithubApp: GitHub.NullableIntegration?
        public var authorAssociation: GitHubContracts6.Repos.Issues.Reply.Update.AuthorAssociation?
        public var reactions: GitHub.ReactionRollup?
        public var subIssuesSummary: GitHub.SubIssuesSummary?
        public var parentIssueUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var pinnedComment: GitHub.NullableIssueComment?
        public var issueDependenciesSummary: GitHub.IssueDependenciesSummary?
        public var issueFieldValues: [GitHub.IssueFieldValue]?
        public var suggestions: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions?

        public init(
            id: Int64,
            nodeId: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            repositoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            labelsUrl: Swift.String,
            commentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            eventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            number: Int64,
            state: Swift.String,
            title: Swift.String,
            labels: [GitHubContracts6.Repos.Issues.Reply.Update.Labels],
            locked: Bool,
            comments: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: GitHubContracts6.Repos.Issues.Reply.Update.Status? = nil,
            stateReason: GitHubContracts6.Repos.Issues.Reply.Update.StateReason? = nil,
            body: Swift.String? = nil,
            user: GitHub.NullableSimpleUser? = nil,
            assignee: GitHub.NullableSimpleUser? = nil,
            assignees: [GitHub.SimpleUser]? = nil,
            milestone: GitHub.NullableMilestone? = nil,
            activeLockReason: Swift.String? = nil,
            pullRequest: GitHubContracts6.Repos.Issues.Reply.Update.PullRequest? = nil,
            closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            draft: Bool? = nil,
            closedBy: GitHub.NullableSimpleUser? = nil,
            bodyHtml: Swift.String? = nil,
            bodyText: Swift.String? = nil,
            timelineUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            type: GitHub.IssueType? = nil,
            repository: GitHub.Repository? = nil,
            performedViaGithubApp: GitHub.NullableIntegration? = nil,
            authorAssociation: GitHubContracts6.Repos.Issues.Reply.Update.AuthorAssociation? = nil,
            reactions: GitHub.ReactionRollup? = nil,
            subIssuesSummary: GitHub.SubIssuesSummary? = nil,
            parentIssueUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            pinnedComment: GitHub.NullableIssueComment? = nil,
            issueDependenciesSummary: GitHub.IssueDependenciesSummary? = nil,
            issueFieldValues: [GitHub.IssueFieldValue]? = nil,
            suggestions: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.repositoryUrl = repositoryUrl
            self.labelsUrl = labelsUrl
            self.commentsUrl = commentsUrl
            self.eventsUrl = eventsUrl
            self.htmlUrl = htmlUrl
            self.number = number
            self.state = state
            self.title = title
            self.labels = labels
            self.locked = locked
            self.comments = comments
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.status = status
            self.stateReason = stateReason
            self.body = body
            self.user = user
            self.assignee = assignee
            self.assignees = assignees
            self.milestone = milestone
            self.activeLockReason = activeLockReason
            self.pullRequest = pullRequest
            self.closedAt = closedAt
            self.draft = draft
            self.closedBy = closedBy
            self.bodyHtml = bodyHtml
            self.bodyText = bodyText
            self.timelineUrl = timelineUrl
            self.type = type
            self.repository = repository
            self.performedViaGithubApp = performedViaGithubApp
            self.authorAssociation = authorAssociation
            self.reactions = reactions
            self.subIssuesSummary = subIssuesSummary
            self.parentIssueUrl = parentIssueUrl
            self.pinnedComment = pinnedComment
            self.issueDependenciesSummary = issueDependenciesSummary
            self.issueFieldValues = issueFieldValues
            self.suggestions = suggestions
        }
    }
}

extension GitHubContracts6.Repos.Issues.Request.ListQuery.State {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts6.Repos.Issues.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts6.Repos.Issues.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts6.Repos.Issues.Request.ListQuery {
    public enum State: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case closed
        case all
    }
}

extension GitHubContracts6.Repos.Issues.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
        case comments
    }
}

extension GitHubContracts6.Repos.Issues.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts6.Repos.Issues.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Issues.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.Request.Create.Title {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.Request.Create.Milestone {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.Request.Create.Labels {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isObject { return .object(try GitHubContracts6.Repos.Issues.Request.Create.Labels.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .object(let value): try GitHubContracts6.Repos.Issues.Request.Create.Labels.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.Request.Create.Labels {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: Swift.String?
        public var description: Swift.String?
        public var color: Swift.String?

        public init(id: Int64? = nil, name: Swift.String? = nil, description: Swift.String? = nil, color: Swift.String? = nil) {
            self.id = id
            self.name = name
            self.description = description
            self.color = color
        }
    }
}

extension GitHubContracts6.Repos.Issues.Request.Create.IssueFieldValues.Value {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Swift.String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(Swift.String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.Request.Create.IssueFieldValues {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case number(Double)
        indirect case list([Swift.String])
        case other(JSON)
    }
}

extension GitHubContracts6.Repos.Issues.Request.Create {
    public enum Title: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension GitHubContracts6.Repos.Issues.Request.Create {
    public enum Milestone: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension GitHubContracts6.Repos.Issues.Request.Create {
    public enum Labels: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case object(GitHubContracts6.Repos.Issues.Request.Create.Labels.Object)
        case other(JSON)
    }
}

extension GitHubContracts6.Repos.Issues.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueFieldValues: Hashable, Sendable, JSON.Coded {
        public var fieldId: Int64
        public var value: GitHubContracts6.Repos.Issues.Request.Create.IssueFieldValues.Value

        public init(fieldId: Int64, value: GitHubContracts6.Repos.Issues.Request.Create.IssueFieldValues.Value) {
            self.fieldId = fieldId
            self.value = value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Issues.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.Title {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "open": .open
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .open: "open"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.StateReason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "not_planned": .notPlanned
            case "duplicate": .duplicate
            case "reopened": .reopened
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .completed: "completed"
        case .notPlanned: "not_planned"
        case .duplicate: "duplicate"
        case .reopened: "reopened"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.Milestone {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.Labels.Object.Confidence {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.Labels.Object {
    public enum Confidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.Labels {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isObject { return .object(try GitHubContracts6.Repos.Issues.Request.Update.Labels.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .object(let value): try GitHubContracts6.Repos.Issues.Request.Update.Labels.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.Labels {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: Swift.String?
        public var description: Swift.String?
        public var color: Swift.String?
        public var rationale: Swift.String?
        public var suggest: Bool?
        public var confidence: GitHubContracts6.Repos.Issues.Request.Update.Labels.Object.Confidence?

        public init(
            id: Int64? = nil,
            name: Swift.String? = nil,
            description: Swift.String? = nil,
            color: Swift.String? = nil,
            rationale: Swift.String? = nil,
            suggest: Bool? = nil,
            confidence: GitHubContracts6.Repos.Issues.Request.Update.Labels.Object.Confidence? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.color = color
            self.rationale = rationale
            self.suggest = suggest
            self.confidence = confidence
        }
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.Assignees.Object.Confidence {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.Assignees.Object {
    public enum Confidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.Assignees {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isObject { return .object(try GitHubContracts6.Repos.Issues.Request.Update.Assignees.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .object(let value): try GitHubContracts6.Repos.Issues.Request.Update.Assignees.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.Assignees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String?
        public var rationale: Swift.String?
        public var suggest: Bool?
        public var confidence: GitHubContracts6.Repos.Issues.Request.Update.Assignees.Object.Confidence?

        public init(login: Swift.String? = nil, rationale: Swift.String? = nil, suggest: Bool? = nil, confidence: GitHubContracts6.Repos.Issues.Request.Update.Assignees.Object.Confidence? = nil) {
            self.login = login
            self.rationale = rationale
            self.suggest = suggest
            self.confidence = confidence
        }
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.IssueFieldValues.Value {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Swift.String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(Swift.String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.IssueFieldValues.Confidence {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.IssueFieldValues {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case number(Double)
        indirect case list([Swift.String])
        case other(JSON)
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.IssueFieldValues {
    public enum Confidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.TypeValue.Object.Confidence {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.TypeValue.Object {
    public enum Confidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.TypeValue {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isObject { return .object(try GitHubContracts6.Repos.Issues.Request.Update.TypeValue.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .object(let value): try GitHubContracts6.Repos.Issues.Request.Update.TypeValue.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update.TypeValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: Swift.String?
        public var rationale: Swift.String?
        public var suggest: Bool?
        public var confidence: GitHubContracts6.Repos.Issues.Request.Update.TypeValue.Object.Confidence?

        public init(value: Swift.String? = nil, rationale: Swift.String? = nil, suggest: Bool? = nil, confidence: GitHubContracts6.Repos.Issues.Request.Update.TypeValue.Object.Confidence? = nil) {
            self.value = value
            self.rationale = rationale
            self.suggest = suggest
            self.confidence = confidence
        }
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update {
    public enum Title: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update {
    public enum StateReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case notPlanned
        case duplicate
        case reopened
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update {
    public enum Milestone: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update {
    public enum Labels: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case object(GitHubContracts6.Repos.Issues.Request.Update.Labels.Object)
        case other(JSON)
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update {
    public enum Assignees: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case object(GitHubContracts6.Repos.Issues.Request.Update.Assignees.Object)
        case other(JSON)
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueFieldValues: Hashable, Sendable, JSON.Coded {
        public var fieldId: Int64
        public var value: GitHubContracts6.Repos.Issues.Request.Update.IssueFieldValues.Value
        public var rationale: Swift.String?
        public var suggest: Bool?
        public var confidence: GitHubContracts6.Repos.Issues.Request.Update.IssueFieldValues.Confidence?

        public init(
            fieldId: Int64,
            value: GitHubContracts6.Repos.Issues.Request.Update.IssueFieldValues.Value,
            rationale: Swift.String? = nil,
            suggest: Bool? = nil,
            confidence: GitHubContracts6.Repos.Issues.Request.Update.IssueFieldValues.Confidence? = nil
        ) {
            self.fieldId = fieldId
            self.value = value
            self.rationale = rationale
            self.suggest = suggest
            self.confidence = confidence
        }
    }
}

extension GitHubContracts6.Repos.Issues.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case object(GitHubContracts6.Repos.Issues.Request.Update.TypeValue.Object)
        case other(JSON)
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.StateReason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "reopened": .reopened
            case "not_planned": .notPlanned
            case "duplicate": .duplicate
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .completed: "completed"
        case .reopened: "reopened"
        case .notPlanned: "not_planned"
        case .duplicate: "duplicate"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Labels.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArchivedBy: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String
        public var id: Int64
        public var nodeId: Swift.String
        public var avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var followingUrl: Swift.String
        public var gistsUrl: Swift.String
        public var starredUrl: Swift.String
        public var subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var eventsUrl: Swift.String
        public var receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var type: Swift.String
        public var siteAdmin: Bool
        public var name: Swift.String?
        public var email: Swift.String?
        public var gravatarId: Swift.String?
        public var starredAt: Swift.String?
        public var userViewType: Swift.String?

        public init(
            login: Swift.String,
            id: Int64,
            nodeId: Swift.String,
            avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            followingUrl: Swift.String,
            gistsUrl: Swift.String,
            starredUrl: Swift.String,
            subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            eventsUrl: Swift.String,
            receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            type: Swift.String,
            siteAdmin: Bool,
            name: Swift.String? = nil,
            email: Swift.String? = nil,
            gravatarId: Swift.String? = nil,
            starredAt: Swift.String? = nil,
            userViewType: Swift.String? = nil
        ) {
            self.login = login
            self.id = id
            self.nodeId = nodeId
            self.avatarUrl = avatarUrl
            self.url = url
            self.htmlUrl = htmlUrl
            self.followersUrl = followersUrl
            self.followingUrl = followingUrl
            self.gistsUrl = gistsUrl
            self.starredUrl = starredUrl
            self.subscriptionsUrl = subscriptionsUrl
            self.organizationsUrl = organizationsUrl
            self.reposUrl = reposUrl
            self.eventsUrl = eventsUrl
            self.receivedEventsUrl = receivedEventsUrl
            self.type = type
            self.siteAdmin = siteAdmin
            self.name = name
            self.email = email
            self.gravatarId = gravatarId
            self.starredAt = starredAt
            self.userViewType = userViewType
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Labels {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isObject { return .object(try GitHubContracts6.Repos.Issues.Reply.Update.Labels.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .object(let value): try GitHubContracts6.Repos.Issues.Reply.Update.Labels.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Labels {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var nodeId: Swift.String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var name: Swift.String?
        public var description: Swift.String?
        public var color: Swift.String?
        public var `default`: Bool?
        public var archivedBy: GitHubContracts6.Repos.Issues.Reply.Update.Labels.Object.ArchivedBy?

        public init(
            id: Int64? = nil,
            nodeId: Swift.String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            name: Swift.String? = nil,
            description: Swift.String? = nil,
            color: Swift.String? = nil,
            default: Bool? = nil,
            archivedBy: GitHubContracts6.Repos.Issues.Reply.Update.Labels.Object.ArchivedBy? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.name = name
            self.description = description
            self.color = color
            self.`default` = `default`
            self.archivedBy = archivedBy
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.AuthorAssociation {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "COLLABORATOR": .collaborator
            case "CONTRIBUTOR": .contributor
            case "FIRST_TIMER": .firstTimer
            case "FIRST_TIME_CONTRIBUTOR": .firstTimeContributor
            case "MANNEQUIN": .mannequin
            case "MEMBER": .member
            case "NONE": .none
            case "OWNER": .owner
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .collaborator: "COLLABORATOR"
        case .contributor: "CONTRIBUTOR"
        case .firstTimer: "FIRST_TIMER"
        case .firstTimeContributor: "FIRST_TIME_CONTRIBUTOR"
        case .mannequin: "MANNEQUIN"
        case .member: "MEMBER"
        case .none: "NONE"
        case .owner: "OWNER"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.TypeValue.Confidence {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.TypeValue.IgnoredReason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "already_applied": .alreadyApplied
            case "issue_already_closed": .issueAlreadyClosed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .alreadyApplied: "already_applied"
        case .issueAlreadyClosed: "issue_already_closed"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.TypeValue {
    public enum Confidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.TypeValue {
    public enum IgnoredReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alreadyApplied
        case issueAlreadyClosed
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.IssueFieldValues.Value {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Swift.String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(Swift.String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.IssueFieldValues.Confidence {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.IssueFieldValues.IgnoredReason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "already_applied": .alreadyApplied
            case "issue_already_closed": .issueAlreadyClosed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .alreadyApplied: "already_applied"
        case .issueAlreadyClosed: "issue_already_closed"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.IssueFieldValues {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case number(Double)
        indirect case list([Swift.String])
        case other(JSON)
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.IssueFieldValues {
    public enum Confidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.IssueFieldValues {
    public enum IgnoredReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alreadyApplied
        case issueAlreadyClosed
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Labels.Confidence {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Labels.IgnoredReason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "already_applied": .alreadyApplied
            case "issue_already_closed": .issueAlreadyClosed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .alreadyApplied: "already_applied"
        case .issueAlreadyClosed: "issue_already_closed"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Labels {
    public enum Confidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Labels {
    public enum IgnoredReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alreadyApplied
        case issueAlreadyClosed
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Assignees.Confidence {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Assignees.IgnoredReason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "already_applied": .alreadyApplied
            case "issue_already_closed": .issueAlreadyClosed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .alreadyApplied: "already_applied"
        case .issueAlreadyClosed: "issue_already_closed"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Assignees {
    public enum Confidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Assignees {
    public enum IgnoredReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alreadyApplied
        case issueAlreadyClosed
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.State.Confidence {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.State.IgnoredReason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "already_applied": .alreadyApplied
            case "issue_already_closed": .issueAlreadyClosed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .alreadyApplied: "already_applied"
        case .issueAlreadyClosed: "issue_already_closed"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.State {
    public enum Confidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.State {
    public enum IgnoredReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alreadyApplied
        case issueAlreadyClosed
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeValue: Hashable, Sendable, JSON.Coded {
        public var value: Swift.String?
        public var rationale: Swift.String?
        public var suggest: Bool?
        public var confidence: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.TypeValue.Confidence?
        public var ignored: Bool?
        public var ignoredReason: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.TypeValue.IgnoredReason?

        public init(
            value: Swift.String? = nil,
            rationale: Swift.String? = nil,
            suggest: Bool? = nil,
            confidence: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.TypeValue.Confidence? = nil,
            ignored: Bool? = nil,
            ignoredReason: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.TypeValue.IgnoredReason? = nil
        ) {
            self.value = value
            self.rationale = rationale
            self.suggest = suggest
            self.confidence = confidence
            self.ignored = ignored
            self.ignoredReason = ignoredReason
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueFieldValues: Hashable, Sendable, JSON.Coded {
        public var fieldId: Int64?
        public var value: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.IssueFieldValues.Value?
        public var rationale: Swift.String?
        public var suggest: Bool?
        public var confidence: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.IssueFieldValues.Confidence?
        public var ignored: Bool?
        public var ignoredReason: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.IssueFieldValues.IgnoredReason?

        public init(
            fieldId: Int64? = nil,
            value: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.IssueFieldValues.Value? = nil,
            rationale: Swift.String? = nil,
            suggest: Bool? = nil,
            confidence: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.IssueFieldValues.Confidence? = nil,
            ignored: Bool? = nil,
            ignoredReason: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.IssueFieldValues.IgnoredReason? = nil
        ) {
            self.fieldId = fieldId
            self.value = value
            self.rationale = rationale
            self.suggest = suggest
            self.confidence = confidence
            self.ignored = ignored
            self.ignoredReason = ignoredReason
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Labels: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var rationale: Swift.String?
        public var suggest: Bool?
        public var confidence: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Labels.Confidence?
        public var ignored: Bool?
        public var ignoredReason: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Labels.IgnoredReason?

        public init(
            name: Swift.String? = nil,
            rationale: Swift.String? = nil,
            suggest: Bool? = nil,
            confidence: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Labels.Confidence? = nil,
            ignored: Bool? = nil,
            ignoredReason: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Labels.IgnoredReason? = nil
        ) {
            self.name = name
            self.rationale = rationale
            self.suggest = suggest
            self.confidence = confidence
            self.ignored = ignored
            self.ignoredReason = ignoredReason
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assignees: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String?
        public var rationale: Swift.String?
        public var suggest: Bool?
        public var confidence: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Assignees.Confidence?
        public var ignored: Bool?
        public var ignoredReason: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Assignees.IgnoredReason?

        public init(
            login: Swift.String? = nil,
            rationale: Swift.String? = nil,
            suggest: Bool? = nil,
            confidence: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Assignees.Confidence? = nil,
            ignored: Bool? = nil,
            ignoredReason: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Assignees.IgnoredReason? = nil
        ) {
            self.login = login
            self.rationale = rationale
            self.suggest = suggest
            self.confidence = confidence
            self.ignored = ignored
            self.ignoredReason = ignoredReason
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update.Suggestions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct State: Hashable, Sendable, JSON.Coded {
        public var value: Swift.String?
        public var stateReason: Swift.String?
        public var duplicateIssueId: Int64?
        public var rationale: Swift.String?
        public var suggest: Bool?
        public var confidence: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.State.Confidence?
        public var ignored: Bool?
        public var ignoredReason: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.State.IgnoredReason?

        public init(
            value: Swift.String? = nil,
            stateReason: Swift.String? = nil,
            duplicateIssueId: Int64? = nil,
            rationale: Swift.String? = nil,
            suggest: Bool? = nil,
            confidence: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.State.Confidence? = nil,
            ignored: Bool? = nil,
            ignoredReason: GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.State.IgnoredReason? = nil
        ) {
            self.value = value
            self.stateReason = stateReason
            self.duplicateIssueId = duplicateIssueId
            self.rationale = rationale
            self.suggest = suggest
            self.confidence = confidence
            self.ignored = ignored
            self.ignoredReason = ignoredReason
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var category: Swift.String

        public init(id: Int64, name: Swift.String, category: Swift.String) {
            self.id = id
            self.name = name
            self.category = category
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update {
    public enum StateReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case reopened
        case notPlanned
        case duplicate
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update {
    public enum Labels: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case object(GitHubContracts6.Repos.Issues.Reply.Update.Labels.Object)
        case other(JSON)
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequest: Hashable, Sendable, JSON.Coded {
        public var mergedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var diffUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var patchUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            mergedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            diffUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            patchUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.mergedAt = mergedAt
            self.diffUrl = diffUrl
            self.htmlUrl = htmlUrl
            self.patchUrl = patchUrl
            self.url = url
        }
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update {
    public enum AuthorAssociation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case collaborator
        case contributor
        case firstTimer
        case firstTimeContributor
        case mannequin
        case member
        case none
        case owner
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Suggestions: Hashable, Sendable, JSON.Coded {
        public var type: [GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.TypeValue]?
        public var issueFieldValues: [GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.IssueFieldValues]?
        public var labels: [GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Labels]?
        public var assignees: [GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Assignees]?
        public var state: [GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.State]?

        public init(
            type: [GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.TypeValue]? = nil,
            issueFieldValues: [GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.IssueFieldValues]? = nil,
            labels: [GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Labels]? = nil,
            assignees: [GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.Assignees]? = nil,
            state: [GitHubContracts6.Repos.Issues.Reply.Update.Suggestions.State]? = nil
        ) {
            self.type = type
            self.issueFieldValues = issueFieldValues
            self.labels = labels
            self.assignees = assignees
            self.state = state
        }
    }
}
