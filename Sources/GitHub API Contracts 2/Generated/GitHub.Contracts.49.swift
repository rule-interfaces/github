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

extension GitHubContracts2.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FailedInvitations: FailedInvitations.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                _ query: GitHubContracts2.Orgs.FailedInvitations.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.FailedInvitations.Reply.ListHeaders, [GitHub.OrganizationInvitation]>
        }
    }
}

extension GitHubContracts2.Orgs.FailedInvitations: HTTP.Interface {}

extension GitHubContracts2.Orgs.FailedInvitations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "failed_invitations"
        HTTP.Query.form(GitHubContracts2.Orgs.FailedInvitations.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts2.Orgs.FailedInvitations.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.OrganizationInvitation].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts2.Orgs.FailedInvitations.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.OrganizationInvitation].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts2.Orgs.FailedInvitations {
    public enum Request {}
}

extension GitHubContracts2.Orgs.FailedInvitations.Request {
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

extension GitHubContracts2.Orgs.FailedInvitations {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.FailedInvitations.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts2.Orgs.FailedInvitations.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts2.Orgs.FailedInvitations.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
