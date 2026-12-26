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
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func delete(org: Swift.String, username: Swift.String) async throws(GitHub.Failure)
            func replace(org: Swift.String, username: Swift.String, roleId: Int64) async throws(GitHub.Failure)
            func delete(org: Swift.String, username: Swift.String, roleId: Int64) async throws(GitHub.Failure)
            func list(
                org: Swift.String,
                roleId: Int64,
                _ query: GitHubContracts3.Orgs.OrganizationRoles.Users.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.OrganizationRoles.Users.Reply.ListHeaders, [GitHub.UserRoleAssignment]>
        }
    }
}

extension GitHubContracts3.Orgs.OrganizationRoles.Users: HTTP.Interface {}

extension GitHubContracts3.Orgs.OrganizationRoles.Users.DeleteOrgUsername: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "organization-roles/users"
        \.username
    }
}

extension GitHubContracts3.Orgs.OrganizationRoles.Users.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "organization-roles/users"
        \.username
        \.roleId
    }
}

extension GitHubContracts3.Orgs.OrganizationRoles.Users.DeleteOrgUsernameRoleId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "organization-roles/users"
        \.username
        \.roleId
    }
}

extension GitHubContracts3.Orgs.OrganizationRoles.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "organization-roles"
        \.roleId
        "users"
        HTTP.Query.form(GitHubContracts3.Orgs.OrganizationRoles.Users.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts3.Orgs.OrganizationRoles.Users.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.UserRoleAssignment].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts3.Orgs.OrganizationRoles.Users.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.UserRoleAssignment].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts3.Orgs.OrganizationRoles.Users {
    public enum Request {}
}

extension GitHubContracts3.Orgs.OrganizationRoles.Users.Request {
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

extension GitHubContracts3.Orgs.OrganizationRoles.Users {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.OrganizationRoles.Users.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.OrganizationRoles.Users.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts3.Orgs.OrganizationRoles.Users.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
