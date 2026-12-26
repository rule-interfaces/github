public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1
public import JSON

extension GitHub.Path.Repos.Item.Hook {
    public struct Delivery: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let hookId: Int64
        package let deliveryId: Int64
    }
}

extension GitHub.Path.Repos.Item.Hook {
    public func delivery(_ deliveryId: Int64) -> GitHub.Path.Repos.Item.Hook.Delivery { .init(contract: contract, owner: owner, repo: repo, hookId: hookId, deliveryId: deliveryId) }
}

extension GitHub.Path.Repos.Item.Hook.Delivery {
    public func get() async throws(GitHub.Failure) -> GitHub.HookDelivery {
        try await self.contract.repos.hooks.deliveries.get(owner: self.owner, repo: self.repo, hookId: self.hookId, deliveryId: self.deliveryId)
    }

    public func attempts() async throws(GitHub.Failure) -> JSON {
        try await self.contract.repos.hooks.deliveries.attempts(owner: self.owner, repo: self.repo, hookId: self.hookId, deliveryId: self.deliveryId)
    }
}
