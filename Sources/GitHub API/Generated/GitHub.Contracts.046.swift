public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item {
    public struct Hook: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let hookId: Int64
    }
}

extension GitHub.Path.Repos.Item {
    public func hook(_ hookId: Int64) -> GitHub.Path.Repos.Item.Hook { .init(contract: contract, owner: owner, repo: repo, hookId: hookId) }
}

extension GitHub.Path.Repos.Item.Hook {
    public func get() async throws(GitHub.Failure) -> GitHub.Hook { try await self.contract.repos.hooks.get(owner: self.owner, repo: self.repo, hookId: self.hookId) }

    public func update(
        config: GitHub.WebhookConfig? = nil,
        events: [Swift.String]? = nil,
        addEvents: [Swift.String]? = nil,
        removeEvents: [Swift.String]? = nil,
        active: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.Hook {
        try await self.contract.repos.hooks.update(
            owner: self.owner,
            repo: self.repo,
            hookId: self.hookId,
            GitHubContracts6.Repos.Hooks.Request.Update(config: config, events: events, addEvents: addEvents, removeEvents: removeEvents, active: active)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.hooks.delete(owner: self.owner, repo: self.repo, hookId: self.hookId) }

    public func pings() async throws(GitHub.Failure) { try await self.contract.repos.hooks.pings(owner: self.owner, repo: self.repo, hookId: self.hookId) }

    public func tests() async throws(GitHub.Failure) { try await self.contract.repos.hooks.tests(owner: self.owner, repo: self.repo, hookId: self.hookId) }
}
