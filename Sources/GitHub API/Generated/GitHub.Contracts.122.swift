public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.User.Blocks {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.User.Blocks {
    public func callAsFunction(_ username: Swift.String) -> GitHub.Path.User.Blocks.Item { .init(contract: contract, username: username) }
}

extension GitHub.Path.User.Blocks.Item {
    public func get() async throws(GitHub.Failure) { try await self.contract.user.blocks.get(username: self.username) }

    public func replace() async throws(GitHub.Failure) { try await self.contract.user.blocks.replace(username: self.username) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.user.blocks.delete(username: self.username) }
}
