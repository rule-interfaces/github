public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Organizations.Item.Actions.Cache {
    public struct RetentionLimit: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Organizations.Item.Actions.Cache {
    public var retentionLimit: GitHub.Path.Organizations.Item.Actions.Cache.RetentionLimit { .init(contract: contract, org: org) }
}

extension GitHub.Path.Organizations.Item.Actions.Cache.RetentionLimit {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsCacheRetentionLimitForOrganization { try await self.contract.organizations.actions.cache.retentionLimit.get(org: self.org) }

    public func replace(maxCacheRetentionDays: Int64? = nil) async throws(GitHub.Failure) {
        try await self.contract.organizations.actions.cache.retentionLimit.replace(
            org: self.org,
            GitHubContracts9.Organizations.Actions.Cache.RetentionLimit.Request.Replace(maxCacheRetentionDays: maxCacheRetentionDays)
        )
    }
}
