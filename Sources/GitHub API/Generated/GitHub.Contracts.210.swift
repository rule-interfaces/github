public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.Users.Item {
    public struct ReceivedEvents: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item {
    public var receivedEvents: GitHub.Path.Users.Item.ReceivedEvents { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.ReceivedEvents {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Event] {
        try await self.contract.users.receivedEvents.list(username: self.username, GitHubContracts10.Users.ReceivedEvents.Request.ListQuery(perPage: perPage, page: page))
    }
}
