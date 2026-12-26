public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Users.Item {
    public struct Installation: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item {
    public var installation: GitHub.Path.Users.Item.Installation { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.Installation {
    public func get(clientId: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.Installation {
        try await self.contract.users.installation.get(username: self.username, GitHubContracts10.Users.Installation.Request.GetQuery(clientId: clientId))
    }
}
