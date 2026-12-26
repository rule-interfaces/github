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

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list(
                planId: Int64,
                _ query: GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Reply.ListHeaders, [GitHub.MarketplacePurchase]>
        }
    }
}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts: HTTP.Interface {}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "marketplace_listing/stubbed/plans"
        \.planId
        "accounts"
        HTTP.Query.form(GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.MarketplacePurchase].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.MarketplacePurchase].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts {
    public enum Request {}
}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var sort: GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Request.ListQuery.Sort?
        public var direction: GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Request.ListQuery.Direction?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            sort: GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Request.ListQuery.Sort? = nil,
            direction: GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Request.ListQuery.Direction? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.sort = sort
            self.direction = direction
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts {
    public enum Reply {}
}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
    }
}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
