public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Enterprise.Actions.Cache {
    public struct StorageLimit: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Actions.Cache {
    public var storageLimit: GitHub.Path.Enterprise.Actions.Cache.StorageLimit { .init(contract: contract, enterprise: enterprise) }
}

extension GitHub.Path.Enterprise.Actions.Cache.StorageLimit {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsCacheStorageLimitForEnterprise { try await self.contract.enterprises.actions.cache.storageLimit.get(enterprise: self.enterprise) }

    public func replace(maxCacheSizeGb: Int64? = nil) async throws(GitHub.Failure) {
        try await self.contract.enterprises.actions.cache.storageLimit.replace(
            enterprise: self.enterprise,
            GitHubContracts9.Enterprises.Actions.Cache.StorageLimit.Request.Replace(maxCacheSizeGb: maxCacheSizeGb)
        )
    }
}
