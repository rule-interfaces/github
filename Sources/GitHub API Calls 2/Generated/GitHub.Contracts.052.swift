public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Actions.Cache {
    public struct StorageLimit: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions.Cache {
    public var storageLimit: GitHub.Path.Repos.Item.Actions.Cache.StorageLimit { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.Cache.StorageLimit {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsCacheStorageLimitForRepository { try await self.contract.repos.actions.cache.storageLimit.get(owner: self.owner, repo: self.repo) }

    public func replace(maxCacheSizeGb: Int64? = nil) async throws(GitHub.Failure) {
        try await self.contract.repos.actions.cache.storageLimit.replace(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Actions.Cache.StorageLimit.Request.Replace(maxCacheSizeGb: maxCacheSizeGb)
        )
    }
}
