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
    public struct GpgKeys: GpgKeys.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GitHubContracts10.User.GpgKeys.Request.ListQuery) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.GpgKeys.Reply.ListHeaders, [GitHub.GpgKey]>
            func create(_ request: GitHubContracts10.User.GpgKeys.Request.Create) async throws(GitHub.Failure) -> GitHub.GpgKey
            func get(gpgKeyId: Int64) async throws(GitHub.Failure) -> GitHub.GpgKey
            func delete(gpgKeyId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts10.User.GpgKeys: HTTP.Interface {}

extension GitHubContracts10.User.GpgKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/gpg_keys"
        HTTP.Query.form(GitHubContracts10.User.GpgKeys.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.User.GpgKeys.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.GpgKey].Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.User.GpgKeys.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.GpgKey].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.User.GpgKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user/gpg_keys"
        HTTP.Body.json(GitHubContracts10.User.GpgKeys.Request.Create.self)
    }
}

extension GitHubContracts10.User.GpgKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/gpg_keys"
        \.gpgKeyId
    }
}

extension GitHubContracts10.User.GpgKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user/gpg_keys"
        \.gpgKeyId
    }
}

extension GitHubContracts10.User.GpgKeys {
    public enum Request {}
}

extension GitHubContracts10.User.GpgKeys.Request {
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

extension GitHubContracts10.User.GpgKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var armoredPublicKey: Swift.String
        public var name: Swift.String?

        public init(armoredPublicKey: Swift.String, name: Swift.String? = nil) {
            self.armoredPublicKey = armoredPublicKey
            self.name = name
        }
    }
}

extension GitHubContracts10.User.GpgKeys {
    public enum Reply {}
}

extension GitHubContracts10.User.GpgKeys.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.GpgKeys.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.User.GpgKeys.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
