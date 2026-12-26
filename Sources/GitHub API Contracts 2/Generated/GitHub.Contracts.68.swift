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

extension GitHubContracts2.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invitations: Invitations.Interface, Sendable {
        public protocol Interface {
            var teams: GitHubContracts2.Orgs.Invitations.Teams { get }
            func list(
                org: Swift.String,
                _ query: GitHubContracts2.Orgs.Invitations.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Invitations.Reply.ListHeaders, [GitHub.OrganizationInvitation]>
            func create(org: Swift.String, _ request: GitHubContracts2.Orgs.Invitations.Request.Create) async throws(GitHub.Failure) -> GitHub.OrganizationInvitation
            func delete(org: Swift.String, invitationId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.Invitations: HTTP.Interface {}

extension GitHubContracts2.Orgs.Invitations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "invitations"
        HTTP.Query.form(GitHubContracts2.Orgs.Invitations.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts2.Orgs.Invitations.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.OrganizationInvitation].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts2.Orgs.Invitations.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.OrganizationInvitation].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts2.Orgs.Invitations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "invitations"
        HTTP.Body.json(GitHubContracts2.Orgs.Invitations.Request.Create.self)
    }
}

extension GitHubContracts2.Orgs.Invitations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "invitations"
        \.invitationId
    }
}

extension GitHubContracts2.Orgs.Invitations {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Invitations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var role: GitHubContracts2.Orgs.Invitations.Request.ListQuery.Role?
        public var invitationSource: GitHubContracts2.Orgs.Invitations.Request.ListQuery.InvitationSource?

        public init(
            perPage: Int64? = nil,
            page: Int64? = nil,
            role: GitHubContracts2.Orgs.Invitations.Request.ListQuery.Role? = nil,
            invitationSource: GitHubContracts2.Orgs.Invitations.Request.ListQuery.InvitationSource? = nil
        ) {
            self.perPage = perPage
            self.page = page
            self.role = role
            self.invitationSource = invitationSource
        }
    }
}

extension GitHubContracts2.Orgs.Invitations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var inviteeId: Int64?
        public var email: Swift.String?
        public var role: GitHubContracts2.Orgs.Invitations.Request.Create.Role?
        public var teamIds: [Int64]?

        public init(inviteeId: Int64? = nil, email: Swift.String? = nil, role: GitHubContracts2.Orgs.Invitations.Request.Create.Role? = nil, teamIds: [Int64]? = nil) {
            self.inviteeId = inviteeId
            self.email = email
            self.role = role
            self.teamIds = teamIds
        }
    }
}

extension GitHubContracts2.Orgs.Invitations {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.Invitations.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts2.Orgs.Invitations.Request.ListQuery.Role {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts2.Orgs.Invitations.Request.ListQuery.InvitationSource {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts2.Orgs.Invitations.Request.ListQuery {
    public enum Role: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case admin
        case directMember = "direct_member"
        case billingManager = "billing_manager"
        case hiringManager = "hiring_manager"
    }
}

extension GitHubContracts2.Orgs.Invitations.Request.ListQuery {
    public enum InvitationSource: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case member
        case scim
    }
}

extension GitHubContracts2.Orgs.Invitations.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts2.Orgs.Invitations.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts2.Orgs.Invitations.Request.Create.Role {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "direct_member": .directMember
            case "billing_manager": .billingManager
            case "reinstate": .reinstate
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .admin: "admin"
        case .directMember: "direct_member"
        case .billingManager: "billing_manager"
        case .reinstate: "reinstate"
        case .other(let value): value
        }
    }
}

extension GitHubContracts2.Orgs.Invitations.Request.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case directMember
        case billingManager
        case reinstate
        case other(Swift.String)
    }
}
