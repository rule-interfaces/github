public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Hook {
    public struct Deliveries: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let hookId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Hook {
    public var deliveries: GitHub.Path.Orgs.Item.Hook.Deliveries { .init(contract: contract, org: org, hookId: hookId) }
}

extension GitHub.Path.Orgs.Item.Hook.Deliveries {
    public func list(
        perPage: Int64? = nil,
        cursor: Swift.String? = nil,
        status: GitHubContracts2.Orgs.Hooks.Deliveries.Request.ListQuery.Status? = nil
    ) async throws(GitHub.Failure) -> [GitHub.HookDeliveryItem] {
        try await self.contract.orgs.hooks.deliveries.list(
            org: self.org,
            hookId: self.hookId,
            GitHubContracts2.Orgs.Hooks.Deliveries.Request.ListQuery(perPage: perPage, cursor: cursor, status: status)
        )
    }
}
