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

extension GitHubContracts6.Repos.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comments: Comments.Interface, Sendable {
        public protocol Interface {
            var pin: GitHubContracts6.Repos.Issues.Comments.Pin { get }
            var reactions: GitHubContracts6.Repos.Issues.Comments.Reactions { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts6.Repos.Issues.Comments.Request.ListOwnerRepoQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Comments.Reply.ListOwnerRepoQueryHeaders, [GitHub.IssueComment]>
            func get(owner: Swift.String, repo: Swift.String, commentId: Int64) async throws(GitHub.Failure) -> GitHub.IssueComment
            func update(owner: Swift.String, repo: Swift.String, commentId: Int64, _ request: GitHubContracts6.Repos.Issues.Comments.Request.Update) async throws(GitHub.Failure) -> GitHub.IssueComment
            func delete(owner: Swift.String, repo: Swift.String, commentId: Int64) async throws(GitHub.Failure)
            func list(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                _ query: GitHubContracts6.Repos.Issues.Comments.Request.ListOwnerRepoIssueNumberQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Comments.Reply.ListOwnerRepoIssueNumberHeaders, [GitHub.IssueComment]>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                issueNumber: Int64,
                _ request: GitHubContracts6.Repos.Issues.Comments.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Comments.Reply.CreateHeaders, GitHub.IssueComment>
        }
    }
}

extension GitHubContracts6.Repos.Issues.Comments: HTTP.Interface {}

extension GitHubContracts6.Repos.Issues.Comments.ListOwnerRepoQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "issues/comments"
        HTTP.Query.form(GitHubContracts6.Repos.Issues.Comments.Request.ListOwnerRepoQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Issues.Comments.Reply.ListOwnerRepoQueryHeaders>, HTTP.Reply.JSON<[GitHub.IssueComment].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Issues.Comments.Reply.ListOwnerRepoQueryHeaders.self), HTTP.Reply.JSON([GitHub.IssueComment].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "issues/comments"
        \.commentId
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "issues/comments"
        \.commentId
        HTTP.Body.json(GitHubContracts6.Repos.Issues.Comments.Request.Update.self)
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "issues/comments"
        \.commentId
    }
}

extension GitHubContracts6.Repos.Issues.Comments.ListOwnerRepoIssueNumber: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/issues/comments/{}", "repos/{}/{}/issues/events/{}")
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "comments"
        HTTP.Query.form(GitHubContracts6.Repos.Issues.Comments.Request.ListOwnerRepoIssueNumberQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Issues.Comments.Reply.ListOwnerRepoIssueNumberHeaders>, HTTP.Reply.JSON<[GitHub.IssueComment].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Issues.Comments.Reply.ListOwnerRepoIssueNumberHeaders.self), HTTP.Reply.JSON([GitHub.IssueComment].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "comments"
        HTTP.Body.json(GitHubContracts6.Repos.Issues.Comments.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Issues.Comments.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.IssueComment.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Issues.Comments.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.IssueComment.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Issues.Comments {
    public enum Request {}
}

extension GitHubContracts6.Repos.Issues.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOwnerRepoQuery: Hashable, Sendable, Form.Coded {
        public var sort: GitHubContracts6.Repos.Issues.Comments.Request.ListOwnerRepoQuery.Sort?
        public var direction: GitHubContracts6.Repos.Issues.Comments.Request.ListOwnerRepoQuery.Direction?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            sort: GitHubContracts6.Repos.Issues.Comments.Request.ListOwnerRepoQuery.Sort? = nil,
            direction: GitHubContracts6.Repos.Issues.Comments.Request.ListOwnerRepoQuery.Direction? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.sort = sort
            self.direction = direction
            self.since = since
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var body: Swift.String

        public init(body: Swift.String) {
            self.body = body
        }
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOwnerRepoIssueNumberQuery: Hashable, Sendable, Form.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var perPage: Int64?
        public var page: Int64?

        public init(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, perPage: Int64? = nil, page: Int64? = nil) {
            self.since = since
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var body: Swift.String

        public init(body: Swift.String) {
            self.body = body
        }
    }
}

extension GitHubContracts6.Repos.Issues.Comments {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Issues.Comments.Reply {
    public struct ListOwnerRepoQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Reply {
    public struct ListOwnerRepoIssueNumberHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Request.ListOwnerRepoQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts6.Repos.Issues.Comments.Request.ListOwnerRepoQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts6.Repos.Issues.Comments.Request.ListOwnerRepoQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Request.ListOwnerRepoQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Reply.ListOwnerRepoQueryHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Issues.Comments.Reply.ListOwnerRepoQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Reply.ListOwnerRepoIssueNumberHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Issues.Comments.Reply.ListOwnerRepoIssueNumberHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Issues.Comments.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
