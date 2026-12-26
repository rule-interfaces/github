public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types

extension GitHub.Path.Orgs.Item.OrganizationRoles.Teams {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let teamSlug: Swift.String
        package let roleId: Int64
    }
}

extension GitHub.Path.Orgs.Item.OrganizationRoles.Teams {
    public func callAsFunction(_ teamSlug: Swift.String, _ roleId: Int64) -> GitHub.Path.Orgs.Item.OrganizationRoles.Teams.Item {
        .init(contract: contract, org: org, teamSlug: teamSlug, roleId: roleId)
    }
}

extension GitHub.Path.Orgs.Item.OrganizationRoles.Teams.Item {
    public func replace() async throws(GitHub.Failure) { try await self.contract.orgs.organizationRoles.teams.replace(org: self.org, teamSlug: self.teamSlug, roleId: self.roleId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.organizationRoles.teams.delete(org: self.org, teamSlug: self.teamSlug, roleId: self.roleId) }
}
