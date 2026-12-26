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

extension GitHubContracts10.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SshSigningKeys: SshSigningKeys.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: GitHubContracts10.User.SshSigningKeys.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.SshSigningKeys.Reply.ListHeaders, [GitHub.SshSigningKey]>
            func create(_ request: GitHubContracts10.User.SshSigningKeys.Request.Create) async throws(GitHub.Failure) -> GitHub.SshSigningKey
            func get(sshSigningKeyId: Int64) async throws(GitHub.Failure) -> GitHub.SshSigningKey
            func delete(sshSigningKeyId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts10.User.SshSigningKeys: HTTP.Interface {}

extension GitHubContracts10.User.SshSigningKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/ssh_signing_keys"
        HTTP.Query.form(GitHubContracts10.User.SshSigningKeys.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.User.SshSigningKeys.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.SshSigningKey].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.User.SshSigningKeys.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.SshSigningKey].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.User.SshSigningKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user/ssh_signing_keys"
        HTTP.Body.json(GitHubContracts10.User.SshSigningKeys.Request.Create.self)
    }
}

extension GitHubContracts10.User.SshSigningKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/ssh_signing_keys"
        \.sshSigningKeyId
    }
}

extension GitHubContracts10.User.SshSigningKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user/ssh_signing_keys"
        \.sshSigningKeyId
    }
}

extension GitHubContracts10.User.SshSigningKeys {
    public enum Request {}
}

extension GitHubContracts10.User.SshSigningKeys.Request {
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

extension GitHubContracts10.User.SshSigningKeys.Request {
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

extension GitHubContracts10.User.SshSigningKeys {
    public enum Reply {}
}

extension GitHubContracts10.User.SshSigningKeys.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.SshSigningKeys.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.User.SshSigningKeys.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
