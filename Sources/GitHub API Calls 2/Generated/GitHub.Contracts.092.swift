public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Actions {
    public struct Policy: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let policyId: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions {
    public func policy(_ policyId: Int64) -> GitHub.Path.Repos.Item.Actions.Policy { .init(contract: contract, owner: owner, repo: repo, policyId: policyId) }
}

extension GitHub.Path.Repos.Item.Actions.Policy {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsPolicy { try await self.contract.repos.actions.policies.get(owner: self.owner, repo: self.repo, policyId: self.policyId) }

    public func replace(
        name: Swift.String? = nil,
        enforcement: GitHubContracts4.Repos.Actions.Policies.Request.Replace.Enforcement? = nil,
        conditions: GitHub.ActionsPolicyRepoConditions? = nil,
        rules: [GitHub.ActionsRule]? = nil
    ) async throws(GitHub.Failure) -> GitHub.ActionsPolicy {
        try await self.contract.repos.actions.policies.replace(
            owner: self.owner,
            repo: self.repo,
            policyId: self.policyId,
            GitHubContracts4.Repos.Actions.Policies.Request.Replace(name: name, enforcement: enforcement, conditions: conditions, rules: rules)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.actions.policies.delete(owner: self.owner, repo: self.repo, policyId: self.policyId) }
}
