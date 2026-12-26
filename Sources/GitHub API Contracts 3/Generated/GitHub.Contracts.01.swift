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

extension GitHubContracts3.Orgs.OrganizationRoles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            func delete(org: Swift.String, teamSlug: Swift.String) async throws(GitHub.Failure)
            func replace(org: Swift.String, teamSlug: Swift.String, roleId: Int64) async throws(GitHub.Failure)
            func delete(org: Swift.String, teamSlug: Swift.String, roleId: Int64) async throws(GitHub.Failure)
            func list(
                org: Swift.String,
                roleId: Int64,
                _ query: GitHubContracts3.Orgs.OrganizationRoles.Teams.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.OrganizationRoles.Teams.Reply.ListHeaders, [GitHub.TeamRoleAssignment]>
        }
    }
}

extension GitHubContracts3.Orgs.OrganizationRoles.Teams: HTTP.Interface {}

extension GitHubContracts3.Orgs.OrganizationRoles.Teams.DeleteOrgTeamSlug: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "organization-roles/teams"
        \.teamSlug
    }
}

extension GitHubContracts3.Orgs.OrganizationRoles.Teams.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "organization-roles/teams"
        \.teamSlug
        \.roleId
    }
}

extension GitHubContracts3.Orgs.OrganizationRoles.Teams.DeleteOrgTeamSlugRoleId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "organization-roles/teams"
        \.teamSlug
        \.roleId
    }
}

extension GitHubContracts3.Orgs.OrganizationRoles.Teams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "organization-roles"
        \.roleId
        "teams"
        HTTP.Query.form(GitHubContracts3.Orgs.OrganizationRoles.Teams.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts3.Orgs.OrganizationRoles.Teams.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.TeamRoleAssignment].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts3.Orgs.OrganizationRoles.Teams.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.TeamRoleAssignment].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts3.Orgs.OrganizationRoles.Teams {
    public enum Request {}
}

extension GitHubContracts3.Orgs.OrganizationRoles.Teams.Request {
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

extension GitHubContracts3.Orgs.OrganizationRoles.Teams {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.OrganizationRoles.Teams.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.OrganizationRoles.Teams.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts3.Orgs.OrganizationRoles.Teams.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
