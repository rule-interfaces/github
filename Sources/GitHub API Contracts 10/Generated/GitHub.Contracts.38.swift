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
    public struct SocialAccounts: SocialAccounts.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: GitHubContracts10.User.SocialAccounts.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.SocialAccounts.Reply.ListHeaders, [GitHub.SocialAccount]>
            func create(_ request: GitHubContracts10.User.SocialAccounts.Request.Create) async throws(GitHub.Failure) -> [GitHub.SocialAccount]
            func delete(_ request: GitHubContracts10.User.SocialAccounts.Request.Delete) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts10.User.SocialAccounts: HTTP.Interface {}

extension GitHubContracts10.User.SocialAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/social_accounts"
        HTTP.Query.form(GitHubContracts10.User.SocialAccounts.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.User.SocialAccounts.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.SocialAccount].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.User.SocialAccounts.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.SocialAccount].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.User.SocialAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user/social_accounts"
        HTTP.Body.json(GitHubContracts10.User.SocialAccounts.Request.Create.self)
    }
}

extension GitHubContracts10.User.SocialAccounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user/social_accounts"
        HTTP.Body.json(GitHubContracts10.User.SocialAccounts.Request.Delete.self)
    }
}

extension GitHubContracts10.User.SocialAccounts {
    public enum Request {}
}

extension GitHubContracts10.User.SocialAccounts.Request {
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

extension GitHubContracts10.User.SocialAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accountUrls: [Swift.String]

        public init(accountUrls: [Swift.String]) {
            self.accountUrls = accountUrls
        }
    }
}

extension GitHubContracts10.User.SocialAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var accountUrls: [Swift.String]

        public init(accountUrls: [Swift.String]) {
            self.accountUrls = accountUrls
        }
    }
}

extension GitHubContracts10.User.SocialAccounts {
    public enum Reply {}
}

extension GitHubContracts10.User.SocialAccounts.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.SocialAccounts.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.User.SocialAccounts.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
