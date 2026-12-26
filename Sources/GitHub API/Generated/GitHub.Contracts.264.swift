public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Enterprise.Actions.Cache {
    public struct RetentionLimit: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Actions.Cache {
    public var retentionLimit: GitHub.Path.Enterprise.Actions.Cache.RetentionLimit { .init(contract: contract, enterprise: enterprise) }
}

extension GitHub.Path.Enterprise.Actions.Cache.RetentionLimit {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsCacheRetentionLimitForEnterprise {
        try await self.contract.enterprises.actions.cache.retentionLimit.get(enterprise: self.enterprise)
    }

    public func replace(maxCacheRetentionDays: Int64? = nil) async throws(GitHub.Failure) {
        try await self.contract.enterprises.actions.cache.retentionLimit.replace(
            enterprise: self.enterprise,
            GitHubContracts9.Enterprises.Actions.Cache.RetentionLimit.Request.Replace(maxCacheRetentionDays: maxCacheRetentionDays)
        )
    }
}
