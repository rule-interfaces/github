public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item {
    public struct Ruleset: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let rulesetId: Int64
    }
}

extension GitHub.Path.Orgs.Item {
    public func ruleset(_ rulesetId: Int64) -> GitHub.Path.Orgs.Item.Ruleset { .init(contract: contract, org: org, rulesetId: rulesetId) }
}

extension GitHub.Path.Orgs.Item.Ruleset {
    public func get() async throws(GitHub.Failure) -> GitHub.RepositoryRuleset { try await self.contract.orgs.rulesets.get(org: self.org, rulesetId: self.rulesetId) }

    public func replace(
        name: Swift.String? = nil,
        target: GitHubContracts3.Orgs.Rulesets.Request.Replace.Target? = nil,
        enforcement: GitHubContracts3.Orgs.Rulesets.Request.Replace.Enforcement? = nil,
        bypassActors: [GitHub.RepositoryRulesetBypassActor]? = nil,
        conditions: GitHub.OrgRulesetConditions? = nil,
        rules: [GitHub.OrgRules]? = nil
    ) async throws(GitHub.Failure) -> GitHub.RepositoryRuleset {
        try await self.contract.orgs.rulesets.replace(
            org: self.org,
            rulesetId: self.rulesetId,
            GitHubContracts3.Orgs.Rulesets.Request.Replace(name: name, target: target, enforcement: enforcement, bypassActors: bypassActors, conditions: conditions, rules: rules)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.rulesets.delete(org: self.org, rulesetId: self.rulesetId) }
}
