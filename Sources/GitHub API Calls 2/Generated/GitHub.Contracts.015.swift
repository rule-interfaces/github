public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Role {
    public struct Users: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let roleId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Role {
    public var users: GitHub.Path.Orgs.Item.Role.Users { .init(contract: contract, org: org, roleId: roleId) }
}

extension GitHub.Path.Orgs.Item.Role.Users {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.UserRoleAssignment] {
        try await self.contract.orgs.organizationRoles.users.list(
            org: self.org,
            roleId: self.roleId,
            GitHubContracts3.Orgs.OrganizationRoles.Users.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.OrganizationRoles.Users.Reply.ListHeaders, [GitHub.UserRoleAssignment]> {
        try await self.contract.orgs.organizationRoles.users.list(org: self.org, roleId: self.roleId, GitHubContracts3.Orgs.OrganizationRoles.Users.Request.ListQuery(perPage: perPage, page: page))
    }
}
