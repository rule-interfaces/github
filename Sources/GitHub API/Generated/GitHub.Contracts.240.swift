public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.Users.Item {
    public struct TargetUser: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let targetUser: Swift.String
    }
}

extension GitHub.Path.Users.Item {
    public func targetUser(_ targetUser: Swift.String) -> GitHub.Path.Users.Item.TargetUser { .init(contract: contract, username: username, targetUser: targetUser) }
}

extension GitHub.Path.Users.Item.TargetUser {
    public func get() async throws(GitHub.Failure) { try await self.contract.users.following.get(username: self.username, targetUser: self.targetUser) }
}
