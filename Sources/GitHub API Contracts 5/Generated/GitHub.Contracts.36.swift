import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comments: Comments.Interface, Sendable {
        public protocol Interface {
            var reactions: GitHubContracts5.Repos.Comments.Reactions { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts5.Repos.Comments.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Comments.Reply.ListHeaders, [GitHub.CommitComment]>
            func get(owner: Swift.String, repo: Swift.String, commentId: Int64) async throws(GitHub.Failure) -> GitHub.CommitComment
            func update(owner: Swift.String, repo: Swift.String, commentId: Int64, _ request: GitHubContracts5.Repos.Comments.Request.Update) async throws(GitHub.Failure) -> GitHub.CommitComment
            func delete(owner: Swift.String, repo: Swift.String, commentId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts5.Repos.Comments: HTTP.Interface {}

extension GitHubContracts5.Repos.Comments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "comments"
        HTTP.Query.form(GitHubContracts5.Repos.Comments.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts5.Repos.Comments.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.CommitComment].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts5.Repos.Comments.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.CommitComment].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.Comments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "comments"
        \.commentId
    }
}

extension GitHubContracts5.Repos.Comments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "comments"
        \.commentId
        HTTP.Body.json(GitHubContracts5.Repos.Comments.Request.Update.self)
    }
}

extension GitHubContracts5.Repos.Comments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "comments"
        \.commentId
    }
}

extension GitHubContracts5.Repos.Comments {
    public enum Request {}
}

extension GitHubContracts5.Repos.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?

        public init(perPage: Int64? = nil, page: Int64? = nil) {
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts5.Repos.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var body: Swift.String

        public init(body: Swift.String) {
            self.body = body
        }
    }
}

extension GitHubContracts5.Repos.Comments {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Comments.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts5.Repos.Comments.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts5.Repos.Comments.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
