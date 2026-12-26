public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1
public import JSON

extension GitHub.Path.Orgs.Item.Hook {
    public struct Delivery: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let hookId: Int64
        package let deliveryId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Hook {
    public func delivery(_ deliveryId: Int64) -> GitHub.Path.Orgs.Item.Hook.Delivery { .init(contract: contract, org: org, hookId: hookId, deliveryId: deliveryId) }
}

extension GitHub.Path.Orgs.Item.Hook.Delivery {
    public func get() async throws(GitHub.Failure) -> GitHub.HookDelivery { try await self.contract.orgs.hooks.deliveries.get(org: self.org, hookId: self.hookId, deliveryId: self.deliveryId) }

    public func attempts() async throws(GitHub.Failure) -> JSON { try await self.contract.orgs.hooks.deliveries.attempts(org: self.org, hookId: self.hookId, deliveryId: self.deliveryId) }
}
