public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Organizations.Item.Actions.Cache {
    public struct StorageLimit: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Organizations.Item.Actions.Cache {
    public var storageLimit: GitHub.Path.Organizations.Item.Actions.Cache.StorageLimit { .init(contract: contract, org: org) }
}

extension GitHub.Path.Organizations.Item.Actions.Cache.StorageLimit {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsCacheStorageLimitForOrganization { try await self.contract.organizations.actions.cache.storageLimit.get(org: self.org) }

    public func replace(maxCacheSizeGb: Int64? = nil) async throws(GitHub.Failure) {
        try await self.contract.organizations.actions.cache.storageLimit.replace(
            org: self.org,
            GitHubContracts9.Organizations.Actions.Cache.StorageLimit.Request.Replace(maxCacheSizeGb: maxCacheSizeGb)
        )
    }
}
