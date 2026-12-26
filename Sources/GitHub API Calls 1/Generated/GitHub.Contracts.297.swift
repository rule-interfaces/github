public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types

extension GitHub.Path.Orgs.Item.PublicMembers {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let username: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.PublicMembers {
    public func callAsFunction(_ username: Swift.String) -> GitHub.Path.Orgs.Item.PublicMembers.Item { .init(contract: contract, org: org, username: username) }
}

extension GitHub.Path.Orgs.Item.PublicMembers.Item {
    public func get() async throws(GitHub.Failure) { try await self.contract.orgs.publicMembers.get(org: self.org, username: self.username) }

    public func replace() async throws(GitHub.Failure) { try await self.contract.orgs.publicMembers.replace(org: self.org, username: self.username) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.publicMembers.delete(org: self.org, username: self.username) }
}
