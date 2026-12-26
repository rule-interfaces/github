public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.Users.Item.Events {
    public struct Public: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item.Events {
    public var `public`: GitHub.Path.Users.Item.Events.Public { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.Events.Public {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Event] {
        try await self.contract.users.events.`public`.list(username: self.username, GitHubContracts10.Users.Events.Public.Request.ListQuery(perPage: perPage, page: page))
    }
}
