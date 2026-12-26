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

extension GitHubContracts10.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Following: Following.Interface, Sendable {
        public protocol Interface {
            func list(
                username: Swift.String,
                _ query: GitHubContracts10.Users.Following.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.Following.Reply.ListHeaders, [GitHub.SimpleUser]>
            func get(username: Swift.String, targetUser: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts10.Users.Following: HTTP.Interface {}

extension GitHubContracts10.Users.Following.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "following"
        HTTP.Query.form(GitHubContracts10.Users.Following.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.Users.Following.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.SimpleUser].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.Users.Following.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.SimpleUser].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.Users.Following.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "following"
        \.targetUser
    }
}

extension GitHubContracts10.Users.Following {
    public enum Request {}
}

extension GitHubContracts10.Users.Following.Request {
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

extension GitHubContracts10.Users.Following {
    public enum Reply {}
}

extension GitHubContracts10.Users.Following.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.Users.Following.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.Users.Following.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
