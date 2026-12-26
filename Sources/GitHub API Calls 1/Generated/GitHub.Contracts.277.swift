public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types

extension GitHub.Path.Orgs.Item.OrganizationRoles.Users {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let username: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.OrganizationRoles.Users {
    public func callAsFunction(_ username: Swift.String) -> GitHub.Path.Orgs.Item.OrganizationRoles.Users.Item { .init(contract: contract, org: org, username: username) }
}

extension GitHub.Path.Orgs.Item.OrganizationRoles.Users.Item {
    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.organizationRoles.users.delete(org: self.org, username: self.username) }
}
