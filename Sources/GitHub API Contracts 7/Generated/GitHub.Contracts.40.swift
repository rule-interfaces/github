public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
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
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHubContracts7.Repos.SecurityAdvisories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comments: Comments.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                ghsaId: Swift.String,
                _ query: GitHubContracts7.Repos.SecurityAdvisories.Comments.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.SecurityAdvisories.Comments.Reply.ListHeaders, [GitHub.RepositoryAdvisoryComment]>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                ghsaId: Swift.String,
                _ request: GitHubContracts7.Repos.SecurityAdvisories.Comments.Request.Create
            ) async throws(GitHub.Failure) -> GitHub.RepositoryAdvisoryComment
            func get(owner: Swift.String, repo: Swift.String, ghsaId: Swift.String, commentId: Int64) async throws(GitHub.Failure) -> GitHub.RepositoryAdvisoryComment
            func update(
                owner: Swift.String,
                repo: Swift.String,
                ghsaId: Swift.String,
                commentId: Int64,
                _ request: GitHubContracts7.Repos.SecurityAdvisories.Comments.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.RepositoryAdvisoryComment
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Comments: HTTP.Interface {}

extension GitHubContracts7.Repos.SecurityAdvisories.Comments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "security-advisories"
        \.ghsaId
        "comments"
        HTTP.Query.form(GitHubContracts7.Repos.SecurityAdvisories.Comments.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts7.Repos.SecurityAdvisories.Comments.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.RepositoryAdvisoryComment].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts7.Repos.SecurityAdvisories.Comments.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.RepositoryAdvisoryComment].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Comments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "security-advisories"
        \.ghsaId
        "comments"
        HTTP.Body.json(GitHubContracts7.Repos.SecurityAdvisories.Comments.Request.Create.self)
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Comments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "security-advisories"
        \.ghsaId
        "comments"
        \.commentId
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Comments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "security-advisories"
        \.ghsaId
        "comments"
        \.commentId
        HTTP.Body.json(GitHubContracts7.Repos.SecurityAdvisories.Comments.Request.Update.self)
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Comments {
    public enum Request {}
}

extension GitHubContracts7.Repos.SecurityAdvisories.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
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

extension GitHubContracts7.Repos.SecurityAdvisories.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var body: Swift.String

        public init(body: Swift.String) {
            self.body = body
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var body: Swift.String

        public init(body: Swift.String) {
            self.body = body
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Comments {
    public enum Reply {}
}

extension GitHubContracts7.Repos.SecurityAdvisories.Comments.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Comments.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Comments.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
