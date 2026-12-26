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

extension GitHubContracts9.MarketplaceListing.Stubbed {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Plans: Plans.Interface, Sendable {
        public protocol Interface {
            var accounts: GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts { get }
            func list(
                _ query: GitHubContracts9.MarketplaceListing.Stubbed.Plans.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.MarketplaceListing.Stubbed.Plans.Reply.ListHeaders, [GitHub.MarketplaceListingPlan]>
        }
    }
}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans: HTTP.Interface {}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "marketplace_listing/stubbed/plans"
        HTTP.Query.form(GitHubContracts9.MarketplaceListing.Stubbed.Plans.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts9.MarketplaceListing.Stubbed.Plans.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.MarketplaceListingPlan].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts9.MarketplaceListing.Stubbed.Plans.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.MarketplaceListingPlan].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans {
    public enum Request {}
}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans.Request {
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

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans {
    public enum Reply {}
}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts9.MarketplaceListing.Stubbed.Plans.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
