public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.Users {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users {
    public func callAsFunction(_ username: Swift.String) -> GitHub.Path.Users.Item { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item {
    public func get() async throws(GitHub.Failure) -> GitHubContracts10.Users.Reply.Get { try await self.contract.users.get(username: self.username) }
}
