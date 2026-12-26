public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Actions.Cache {
    public struct RetentionLimit: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions.Cache {
    public var retentionLimit: GitHub.Path.Repos.Item.Actions.Cache.RetentionLimit { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.Cache.RetentionLimit {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsCacheRetentionLimitForRepository {
        try await self.contract.repos.actions.cache.retentionLimit.get(owner: self.owner, repo: self.repo)
    }

    public func replace(maxCacheRetentionDays: Int64? = nil) async throws(GitHub.Failure) {
        try await self.contract.repos.actions.cache.retentionLimit.replace(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Actions.Cache.RetentionLimit.Request.Replace(maxCacheRetentionDays: maxCacheRetentionDays)
        )
    }
}
