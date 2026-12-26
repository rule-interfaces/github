public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Members {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let username: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Members {
    public func callAsFunction(_ username: Swift.String) -> GitHub.Path.Orgs.Item.Members.Item { .init(contract: contract, org: org, username: username) }
}

extension GitHub.Path.Orgs.Item.Members.Item {
    public func get() async throws(GitHub.Failure) { try await self.contract.orgs.members.get(org: self.org, username: self.username) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.members.delete(org: self.org, username: self.username) }
}
