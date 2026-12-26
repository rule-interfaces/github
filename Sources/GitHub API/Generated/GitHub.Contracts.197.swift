public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.Users.Item {
    public struct Events: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item {
    public var events: GitHub.Path.Users.Item.Events { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.Events {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Event] {
        try await self.contract.users.events.list(username: self.username, GitHubContracts10.Users.Events.Request.ListQuery(perPage: perPage, page: page))
    }
}
