public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types

extension GitHub.Path.Repos.Item.Actions {
    public struct CacheStep: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let cacheId: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions {
    public func cache(_ cacheId: Int64) -> GitHub.Path.Repos.Item.Actions.CacheStep { .init(contract: contract, owner: owner, repo: repo, cacheId: cacheId) }
}

extension GitHub.Path.Repos.Item.Actions.CacheStep {
    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.actions.caches.delete(owner: self.owner, repo: self.repo, cacheId: self.cacheId) }
}
