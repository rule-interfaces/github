import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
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
    public struct Timeline: Timeline.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                _ query: GitHubContracts6.Repos.Issues.Timeline.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Timeline.Reply.ListHeaders, [GitHub.TimelineIssueEvents]>
        }
    }
}

extension GitHubContracts6.Repos.Issues.Timeline: HTTP.Interface {}

extension GitHubContracts6.Repos.Issues.Timeline.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/issues/comments/{}", "repos/{}/{}/issues/events/{}")
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "timeline"
        HTTP.Query.form(GitHubContracts6.Repos.Issues.Timeline.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Issues.Timeline.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.TimelineIssueEvents].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Issues.Timeline.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.TimelineIssueEvents].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Issues.Timeline {
    public enum Request {}
}

extension GitHubContracts6.Repos.Issues.Timeline.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var exclude: Swift.String?

        public init(perPage: Int64? = nil, page: Int64? = nil, exclude: Swift.String? = nil) {
            self.perPage = perPage
            self.page = page
            self.exclude = exclude
        }
    }
}

extension GitHubContracts6.Repos.Issues.Timeline {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Issues.Timeline.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.Timeline.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Issues.Timeline.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
