public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item {
    public struct Ruleset: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let rulesetId: Int64
    }
}

extension GitHub.Path.Repos.Item {
    public func ruleset(_ rulesetId: Int64) -> GitHub.Path.Repos.Item.Ruleset { .init(contract: contract, owner: owner, repo: repo, rulesetId: rulesetId) }
}

extension GitHub.Path.Repos.Item.Ruleset {
    public func get(includesParents: Bool? = nil) async throws(GitHub.Failure) -> GitHub.RepositoryRuleset {
        try await self.contract.repos.rulesets.get(owner: self.owner, repo: self.repo, rulesetId: self.rulesetId, GitHubContracts7.Repos.Rulesets.Request.GetQuery(includesParents: includesParents))
    }

    public func replace(
        name: Swift.String? = nil,
        target: GitHubContracts7.Repos.Rulesets.Request.Replace.Target? = nil,
        enforcement: GitHubContracts7.Repos.Rulesets.Request.Replace.Enforcement? = nil,
        bypassActors: [GitHub.RepositoryRulesetBypassActor]? = nil,
        conditions: GitHub.RepositoryRulesetConditions? = nil,
        rules: [GitHub.RepositoryRule]? = nil
    ) async throws(GitHub.Failure) -> GitHub.RepositoryRuleset {
        try await self.contract.repos.rulesets.replace(
            owner: self.owner,
            repo: self.repo,
            rulesetId: self.rulesetId,
            GitHubContracts7.Repos.Rulesets.Request.Replace(name: name, target: target, enforcement: enforcement, bypassActors: bypassActors, conditions: conditions, rules: rules)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.rulesets.delete(owner: self.owner, repo: self.repo, rulesetId: self.rulesetId) }
}
