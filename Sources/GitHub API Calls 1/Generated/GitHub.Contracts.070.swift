public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Networks.Item {
    public struct Events: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Networks.Item {
    public var events: GitHub.Path.Networks.Item.Events { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Networks.Item.Events {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Event] {
        try await self.contract.networks.events.list(owner: self.owner, repo: self.repo, GitHubContracts9.Networks.Events.Request.ListQuery(perPage: perPage, page: page))
    }
}
