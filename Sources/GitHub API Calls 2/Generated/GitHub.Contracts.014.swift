public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Role {
    public struct Teams: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let roleId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Role {
    public var teams: GitHub.Path.Orgs.Item.Role.Teams { .init(contract: contract, org: org, roleId: roleId) }
}

extension GitHub.Path.Orgs.Item.Role.Teams {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.TeamRoleAssignment] {
        try await self.contract.orgs.organizationRoles.teams.list(
            org: self.org,
            roleId: self.roleId,
            GitHubContracts3.Orgs.OrganizationRoles.Teams.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.OrganizationRoles.Teams.Reply.ListHeaders, [GitHub.TeamRoleAssignment]> {
        try await self.contract.orgs.organizationRoles.teams.list(org: self.org, roleId: self.roleId, GitHubContracts3.Orgs.OrganizationRoles.Teams.Request.ListQuery(perPage: perPage, page: page))
    }
}
