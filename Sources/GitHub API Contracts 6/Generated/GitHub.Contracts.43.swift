import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts6.Repos.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suggestions: Suggestions.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                _ query: GitHubContracts6.Repos.Issues.Suggestions.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Suggestions.Reply.ListHeaders, [GitHub.IssueSuggestion]>
            func approve(owner: Swift.String, repo: Swift.String, issueNumber: Int64, suggestionId: Int64) async throws(GitHub.Failure) -> GitHub.IssueSuggestion
            func dismiss(owner: Swift.String, repo: Swift.String, issueNumber: Int64, suggestionId: Int64) async throws(GitHub.Failure) -> GitHub.IssueSuggestion
        }
    }
}

extension GitHubContracts6.Repos.Issues.Suggestions: HTTP.Interface {}

extension GitHubContracts6.Repos.Issues.Suggestions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/issues/comments/{}", "repos/{}/{}/issues/events/{}")
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "suggestions"
        HTTP.Query.form(GitHubContracts6.Repos.Issues.Suggestions.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Issues.Suggestions.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.IssueSuggestion].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Issues.Suggestions.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.IssueSuggestion].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Issues.Suggestions.Approve: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "suggestions"
        \.suggestionId
        "approve"
    }
}

extension GitHubContracts6.Repos.Issues.Suggestions.Dismiss: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "suggestions"
        \.suggestionId
        "dismiss"
    }
}

extension GitHubContracts6.Repos.Issues.Suggestions {
    public enum Request {}
}

extension GitHubContracts6.Repos.Issues.Suggestions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var state: GitHubContracts6.Repos.Issues.Suggestions.Request.ListQuery.State?
        public var action: GitHubContracts6.Repos.Issues.Suggestions.Request.ListQuery.Action?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            state: GitHubContracts6.Repos.Issues.Suggestions.Request.ListQuery.State? = nil,
            action: GitHubContracts6.Repos.Issues.Suggestions.Request.ListQuery.Action? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.state = state
            self.action = action
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts6.Repos.Issues.Suggestions {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Issues.Suggestions.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.Suggestions.Request.ListQuery.State {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts6.Repos.Issues.Suggestions.Request.ListQuery.Action {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts6.Repos.Issues.Suggestions.Request.ListQuery {
    public enum State: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case applied
        case approved
        case dismissed
        case replaced
        case invalidated
        case all
    }
}

extension GitHubContracts6.Repos.Issues.Suggestions.Request.ListQuery {
    public enum Action: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case setType = "set_type"
        case addLabel = "add_label"
        case addField = "add_field"
        case addAssignee = "add_assignee"
        case closeIssue = "close_issue"
    }
}

extension GitHubContracts6.Repos.Issues.Suggestions.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Issues.Suggestions.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
