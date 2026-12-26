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

extension GitHubContracts2.Orgs.Invitations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                invitationId: Int64,
                _ query: GitHubContracts2.Orgs.Invitations.Teams.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Invitations.Teams.Reply.ListHeaders, [GitHub.Team]>
        }
    }
}

extension GitHubContracts2.Orgs.Invitations.Teams: HTTP.Interface {}

extension GitHubContracts2.Orgs.Invitations.Teams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "invitations"
        \.invitationId
        "teams"
        HTTP.Query.form(GitHubContracts2.Orgs.Invitations.Teams.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts2.Orgs.Invitations.Teams.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Team].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts2.Orgs.Invitations.Teams.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Team].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts2.Orgs.Invitations.Teams {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Invitations.Teams.Request {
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

extension GitHubContracts2.Orgs.Invitations.Teams {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.Invitations.Teams.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts2.Orgs.Invitations.Teams.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts2.Orgs.Invitations.Teams.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
