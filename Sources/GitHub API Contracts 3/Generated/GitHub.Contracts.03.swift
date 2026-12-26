public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts3.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrganizationRoles: OrganizationRoles.Interface, Sendable {
        public protocol Interface {
            var teams: GitHubContracts3.Orgs.OrganizationRoles.Teams { get }
            var users: GitHubContracts3.Orgs.OrganizationRoles.Users { get }
            func list(org: Swift.String) async throws(GitHub.Failure) -> GitHubContracts3.Orgs.OrganizationRoles.Reply.List
            func get(org: Swift.String, roleId: Int64) async throws(GitHub.Failure) -> GitHub.OrganizationRole
        }
    }
}

extension GitHubContracts3.Orgs.OrganizationRoles: HTTP.Interface {}

extension GitHubContracts3.Orgs.OrganizationRoles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "organization-roles"
    }
}

extension GitHubContracts3.Orgs.OrganizationRoles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "organization-roles"
        \.roleId
    }
}

extension GitHubContracts3.Orgs.OrganizationRoles {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.OrganizationRoles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var roles: [GitHub.OrganizationRole]?

        public init(totalCount: Int64? = nil, roles: [GitHub.OrganizationRole]? = nil) {
            self.totalCount = totalCount
            self.roles = roles
        }
    }
}
