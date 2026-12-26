public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.Actions {
    public struct Policy: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let policyId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Actions {
    public func policy(_ policyId: Int64) -> GitHub.Path.Orgs.Item.Actions.Policy { .init(contract: contract, org: org, policyId: policyId) }
}

extension GitHub.Path.Orgs.Item.Actions.Policy {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsPolicy { try await self.contract.orgs.actions.policies.get(org: self.org, policyId: self.policyId) }

    public func replace(
        name: Swift.String? = nil,
        enforcement: GitHubContracts1.Orgs.Actions.Policies.Request.Replace.Enforcement? = nil,
        conditions: GitHub.ActionsPolicyOrgConditions? = nil,
        rules: [GitHub.ActionsRule]? = nil
    ) async throws(GitHub.Failure) -> GitHub.ActionsPolicy {
        try await self.contract.orgs.actions.policies.replace(
            org: self.org,
            policyId: self.policyId,
            GitHubContracts1.Orgs.Actions.Policies.Request.Replace(name: name, enforcement: enforcement, conditions: conditions, rules: rules)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.actions.policies.delete(org: self.org, policyId: self.policyId) }
}
