public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Blocks {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let username: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Blocks {
    public func callAsFunction(_ username: Swift.String) -> GitHub.Path.Orgs.Item.Blocks.Item { .init(contract: contract, org: org, username: username) }
}

extension GitHub.Path.Orgs.Item.Blocks.Item {
    public func get() async throws(GitHub.Failure) { try await self.contract.orgs.blocks.get(org: self.org, username: self.username) }

    public func replace() async throws(GitHub.Failure) { try await self.contract.orgs.blocks.replace(org: self.org, username: self.username) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.blocks.delete(org: self.org, username: self.username) }
}
