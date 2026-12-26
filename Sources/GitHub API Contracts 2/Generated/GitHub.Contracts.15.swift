import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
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

extension GitHubContracts2.Orgs.Copilot.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Seats: Seats.Interface, Sendable {
        public protocol Interface {
            func get(
                org: Swift.String,
                _ query: GitHubContracts2.Orgs.Copilot.Billing.Seats.Request.GetQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Copilot.Billing.Seats.Reply.GetHeaders, GitHubContracts2.Orgs.Copilot.Billing.Seats.Reply.Get>
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.Billing.Seats: HTTP.Interface {}

extension GitHubContracts2.Orgs.Copilot.Billing.Seats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "copilot/billing/seats"
        HTTP.Query.form(GitHubContracts2.Orgs.Copilot.Billing.Seats.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts2.Orgs.Copilot.Billing.Seats.Reply.GetHeaders>,
                HTTP.Reply.JSON<GitHubContracts2.Orgs.Copilot.Billing.Seats.Reply.Get.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts2.Orgs.Copilot.Billing.Seats.Reply.GetHeaders.self), HTTP.Reply.JSON(GitHubContracts2.Orgs.Copilot.Billing.Seats.Reply.Get.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts2.Orgs.Copilot.Billing.Seats {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Copilot.Billing.Seats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.Billing.Seats {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.Copilot.Billing.Seats.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.Billing.Seats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var totalSeats: Int64?
        public var seats: [GitHub.CopilotSeatDetails]?

        public init(totalSeats: Int64? = nil, seats: [GitHub.CopilotSeatDetails]? = nil) {
            self.totalSeats = totalSeats
            self.seats = seats
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.Billing.Seats.Reply.GetHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts2.Orgs.Copilot.Billing.Seats.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
