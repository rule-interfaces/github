public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.Users.Item.Events {
    public struct Org: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let org: Swift.String
    }
}

extension GitHub.Path.Users.Item.Events {
    public func org(_ org: Swift.String) -> GitHub.Path.Users.Item.Events.Org { .init(contract: contract, username: username, org: org) }
}

extension GitHub.Path.Users.Item.Events.Org {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Event] {
        try await self.contract.users.events.orgs.list(username: self.username, org: self.org, GitHubContracts10.Users.Events.Orgs.Request.ListQuery(perPage: perPage, page: page))
    }
}
