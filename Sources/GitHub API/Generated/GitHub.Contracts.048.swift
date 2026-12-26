public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Hook {
    public struct Deliveries: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let hookId: Int64
    }
}

extension GitHub.Path.Repos.Item.Hook {
    public var deliveries: GitHub.Path.Repos.Item.Hook.Deliveries { .init(contract: contract, owner: owner, repo: repo, hookId: hookId) }
}

extension GitHub.Path.Repos.Item.Hook.Deliveries {
    public func list(
        perPage: Int64? = nil,
        cursor: Swift.String? = nil,
        status: GitHubContracts6.Repos.Hooks.Deliveries.Request.ListQuery.Status? = nil
    ) async throws(GitHub.Failure) -> [GitHub.HookDeliveryItem] {
        try await self.contract.repos.hooks.deliveries.list(
            owner: self.owner,
            repo: self.repo,
            hookId: self.hookId,
            GitHubContracts6.Repos.Hooks.Deliveries.Request.ListQuery(perPage: perPage, cursor: cursor, status: status)
        )
    }
}
