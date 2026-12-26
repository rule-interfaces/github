public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item {
    public struct Hook: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let hookId: Int64
    }
}

extension GitHub.Path.Orgs.Item {
    public func hook(_ hookId: Int64) -> GitHub.Path.Orgs.Item.Hook { .init(contract: contract, org: org, hookId: hookId) }
}

extension GitHub.Path.Orgs.Item.Hook {
    public func get() async throws(GitHub.Failure) -> GitHub.OrgHook { try await self.contract.orgs.hooks.get(org: self.org, hookId: self.hookId) }

    public func update(
        config: GitHubContracts2.Orgs.Hooks.Request.Update.Config? = nil,
        events: [Swift.String]? = nil,
        active: Bool? = nil,
        name: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.OrgHook {
        try await self.contract.orgs.hooks.update(org: self.org, hookId: self.hookId, GitHubContracts2.Orgs.Hooks.Request.Update(config: config, events: events, active: active, name: name))
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.hooks.delete(org: self.org, hookId: self.hookId) }

    public func pings() async throws(GitHub.Failure) { try await self.contract.orgs.hooks.pings(org: self.org, hookId: self.hookId) }
}
