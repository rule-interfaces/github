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
public import JSON_Macros

extension GitHubContracts10.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GitHubContracts10.User.Keys.Request.ListQuery) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Keys.Reply.ListHeaders, [GitHub.Key]>
            func create(_ request: GitHubContracts10.User.Keys.Request.Create) async throws(GitHub.Failure) -> GitHub.Key
            func get(keyId: Int64) async throws(GitHub.Failure) -> GitHub.Key
            func delete(keyId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts10.User.Keys: HTTP.Interface {}

extension GitHubContracts10.User.Keys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/keys"
        HTTP.Query.form(GitHubContracts10.User.Keys.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.User.Keys.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Key].Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.User.Keys.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Key].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.User.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user/keys"
        HTTP.Body.json(GitHubContracts10.User.Keys.Request.Create.self)
    }
}

extension GitHubContracts10.User.Keys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/keys"
        \.keyId
    }
}

extension GitHubContracts10.User.Keys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user/keys"
        \.keyId
    }
}

extension GitHubContracts10.User.Keys {
    public enum Request {}
}

extension GitHubContracts10.User.Keys.Request {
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

extension GitHubContracts10.User.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var key: Swift.String
        public var title: Swift.String?

        public init(key: Swift.String, title: Swift.String? = nil) {
            self.key = key
            self.title = title
        }
    }
}

extension GitHubContracts10.User.Keys {
    public enum Reply {}
}

extension GitHubContracts10.User.Keys.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.Keys.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.User.Keys.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
