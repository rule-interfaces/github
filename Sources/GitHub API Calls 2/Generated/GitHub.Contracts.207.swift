public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item {
    public struct Events: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var events: GitHub.Path.Repos.Item.Events { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Events {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Event] {
        try await self.contract.repos.events.list(owner: self.owner, repo: self.repo, GitHubContracts5.Repos.Events.Request.ListQuery(perPage: perPage, page: page))
    }
}
