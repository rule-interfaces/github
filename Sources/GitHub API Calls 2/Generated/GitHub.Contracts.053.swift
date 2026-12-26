public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Actions.Cache {
    public struct Usage: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions.Cache {
    public var usage: GitHub.Path.Repos.Item.Actions.Cache.Usage { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.Cache.Usage {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsCacheUsageByRepository { try await self.contract.repos.actions.cache.usage.get(owner: self.owner, repo: self.repo) }
}
