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

extension GitHubContracts10.User.MarketplacePurchases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stubbed: Stubbed.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: GitHubContracts10.User.MarketplacePurchases.Stubbed.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.MarketplacePurchases.Stubbed.Reply.ListHeaders, [GitHub.UserMarketplacePurchase]>
        }
    }
}

extension GitHubContracts10.User.MarketplacePurchases.Stubbed: HTTP.Interface {}

extension GitHubContracts10.User.MarketplacePurchases.Stubbed.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/marketplace_purchases/stubbed"
        HTTP.Query.form(GitHubContracts10.User.MarketplacePurchases.Stubbed.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.User.MarketplacePurchases.Stubbed.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.UserMarketplacePurchase].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.User.MarketplacePurchases.Stubbed.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.UserMarketplacePurchase].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts10.User.MarketplacePurchases.Stubbed {
    public enum Request {}
}

extension GitHubContracts10.User.MarketplacePurchases.Stubbed.Request {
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

extension GitHubContracts10.User.MarketplacePurchases.Stubbed {
    public enum Reply {}
}

extension GitHubContracts10.User.MarketplacePurchases.Stubbed.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.MarketplacePurchases.Stubbed.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.User.MarketplacePurchases.Stubbed.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
