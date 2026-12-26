public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types

extension GitHub.Path.Orgs.Item.OrganizationRoles.Users {
    public struct ItemStep: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let username: Swift.String
        package let roleId: Int64
    }
}

extension GitHub.Path.Orgs.Item.OrganizationRoles.Users {
    public func callAsFunction(_ username: Swift.String, _ roleId: Int64) -> GitHub.Path.Orgs.Item.OrganizationRoles.Users.ItemStep {
        .init(contract: contract, org: org, username: username, roleId: roleId)
    }
}

extension GitHub.Path.Orgs.Item.OrganizationRoles.Users.ItemStep {
    public func replace() async throws(GitHub.Failure) { try await self.contract.orgs.organizationRoles.users.replace(org: self.org, username: self.username, roleId: self.roleId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.organizationRoles.users.delete(org: self.org, username: self.username, roleId: self.roleId) }
}
