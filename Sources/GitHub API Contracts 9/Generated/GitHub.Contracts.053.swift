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

extension GitHubContracts9.Gists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comments: Comments.Interface, Sendable {
        public protocol Interface {
            func list(
                gistId: Swift.String,
                _ query: GitHubContracts9.Gists.Comments.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Gists.Comments.Reply.ListHeaders, [GitHub.GistComment]>
            func create(
                gistId: Swift.String,
                _ request: GitHubContracts9.Gists.Comments.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Gists.Comments.Reply.CreateHeaders, GitHub.GistComment>
            func get(gistId: Swift.String, commentId: Int64) async throws(GitHub.Failure) -> GitHub.GistComment
            func update(gistId: Swift.String, commentId: Int64, _ request: GitHubContracts9.Gists.Comments.Request.Update) async throws(GitHub.Failure) -> GitHub.GistComment
            func delete(gistId: Swift.String, commentId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Gists.Comments: HTTP.Interface {}

extension GitHubContracts9.Gists.Comments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gists"
        \.gistId
        "comments"
        HTTP.Query.form(GitHubContracts9.Gists.Comments.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts9.Gists.Comments.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.GistComment].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts9.Gists.Comments.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.GistComment].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts9.Gists.Comments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gists"
        \.gistId
        "comments"
        HTTP.Body.json(GitHubContracts9.Gists.Comments.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts9.Gists.Comments.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.GistComment.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts9.Gists.Comments.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.GistComment.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts9.Gists.Comments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gists"
        \.gistId
        "comments"
        \.commentId
    }
}

extension GitHubContracts9.Gists.Comments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "gists"
        \.gistId
        "comments"
        \.commentId
        HTTP.Body.json(GitHubContracts9.Gists.Comments.Request.Update.self)
    }
}

extension GitHubContracts9.Gists.Comments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "gists"
        \.gistId
        "comments"
        \.commentId
    }
}

extension GitHubContracts9.Gists.Comments {
    public enum Request {}
}

extension GitHubContracts9.Gists.Comments.Request {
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

extension GitHubContracts9.Gists.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var body: Swift.String

        public init(body: Swift.String) {
            self.body = body
        }
    }
}

extension GitHubContracts9.Gists.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var body: Swift.String

        public init(body: Swift.String) {
            self.body = body
        }
    }
}

extension GitHubContracts9.Gists.Comments {
    public enum Reply {}
}

extension GitHubContracts9.Gists.Comments.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts9.Gists.Comments.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts9.Gists.Comments.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts9.Gists.Comments.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts9.Gists.Comments.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts9.Gists.Comments.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
