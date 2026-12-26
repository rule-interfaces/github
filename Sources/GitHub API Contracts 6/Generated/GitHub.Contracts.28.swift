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
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts6.Repos.Issues.Events.Request.ListOwnerRepoQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Events.Reply.ListOwnerRepoQueryHeaders, [GitHub.IssueEvent]>
            func get(owner: Swift.String, repo: Swift.String, eventId: Int64) async throws(GitHub.Failure) -> GitHub.IssueEvent
            func list(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                _ query: GitHubContracts6.Repos.Issues.Events.Request.ListOwnerRepoIssueNumberQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Events.Reply.ListOwnerRepoIssueNumberHeaders, [GitHub.IssueEventForIssue]>
        }
    }
}

extension GitHubContracts6.Repos.Issues.Events: HTTP.Interface {}

extension GitHubContracts6.Repos.Issues.Events.ListOwnerRepoQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "issues/events"
        HTTP.Query.form(GitHubContracts6.Repos.Issues.Events.Request.ListOwnerRepoQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Issues.Events.Reply.ListOwnerRepoQueryHeaders>, HTTP.Reply.JSON<[GitHub.IssueEvent].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Issues.Events.Reply.ListOwnerRepoQueryHeaders.self), HTTP.Reply.JSON([GitHub.IssueEvent].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Issues.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "issues/events"
        \.eventId
    }
}

extension GitHubContracts6.Repos.Issues.Events.ListOwnerRepoIssueNumber: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/issues/comments/{}", "repos/{}/{}/issues/events/{}")
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "events"
        HTTP.Query.form(GitHubContracts6.Repos.Issues.Events.Request.ListOwnerRepoIssueNumberQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Issues.Events.Reply.ListOwnerRepoIssueNumberHeaders>, HTTP.Reply.JSON<[GitHub.IssueEventForIssue].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Issues.Events.Reply.ListOwnerRepoIssueNumberHeaders.self), HTTP.Reply.JSON([GitHub.IssueEventForIssue].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts6.Repos.Issues.Events {
    public enum Request {}
}

extension GitHubContracts6.Repos.Issues.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOwnerRepoQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?

        public init(perPage: Int64? = nil, page: Int64? = nil) {
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts6.Repos.Issues.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOwnerRepoIssueNumberQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?

        public init(perPage: Int64? = nil, page: Int64? = nil) {
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts6.Repos.Issues.Events {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Issues.Events.Reply {
    public struct ListOwnerRepoQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.Events.Reply {
    public struct ListOwnerRepoIssueNumberHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.Events.Reply.ListOwnerRepoQueryHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Issues.Events.Reply.ListOwnerRepoQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.Events.Reply.ListOwnerRepoIssueNumberHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Issues.Events.Reply.ListOwnerRepoIssueNumberHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
