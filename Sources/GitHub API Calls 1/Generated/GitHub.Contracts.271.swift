public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.Memberships {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let username: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Memberships {
    public func callAsFunction(_ username: Swift.String) -> GitHub.Path.Orgs.Item.Memberships.Item { .init(contract: contract, org: org, username: username) }
}

extension GitHub.Path.Orgs.Item.Memberships.Item {
    public func get() async throws(GitHub.Failure) -> GitHub.OrgMembership { try await self.contract.orgs.memberships.get(org: self.org, username: self.username) }

    public func replace(role: GitHubContracts2.Orgs.Memberships.Request.Replace.Role? = nil) async throws(GitHub.Failure) -> GitHub.OrgMembership {
        try await self.contract.orgs.memberships.replace(org: self.org, username: self.username, GitHubContracts2.Orgs.Memberships.Request.Replace(role: role))
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.memberships.delete(org: self.org, username: self.username) }
}
