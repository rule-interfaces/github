public import GitHub
import GitHub_API_Contracts_8
public import GitHub_Types
public import GitHub_Types_1
public import JSON

extension GitHub.Path.App.Hook {
    public struct Delivery: Sendable {
        package let contract: GitHubContracts.API
        package let deliveryId: Int64
    }
}

extension GitHub.Path.App.Hook {
    public func delivery(_ deliveryId: Int64) -> GitHub.Path.App.Hook.Delivery { .init(contract: contract, deliveryId: deliveryId) }
}

extension GitHub.Path.App.Hook.Delivery {
    public func get() async throws(GitHub.Failure) -> GitHub.HookDelivery { try await self.contract.app.hook.deliveries.get(deliveryId: self.deliveryId) }

    public func attempts() async throws(GitHub.Failure) -> JSON { try await self.contract.app.hook.deliveries.attempts(deliveryId: self.deliveryId) }
}
