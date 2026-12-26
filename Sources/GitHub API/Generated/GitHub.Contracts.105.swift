public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Ruleset {
    public struct Version: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let rulesetId: Int64
        package let versionId: Int64
    }
}

extension GitHub.Path.Repos.Item.Ruleset {
    public func version(_ versionId: Int64) -> GitHub.Path.Repos.Item.Ruleset.Version { .init(contract: contract, owner: owner, repo: repo, rulesetId: rulesetId, versionId: versionId) }
}

extension GitHub.Path.Repos.Item.Ruleset.Version {
    public func get() async throws(GitHub.Failure) -> GitHub.RulesetVersionWithState {
        try await self.contract.repos.rulesets.history.get(owner: self.owner, repo: self.repo, rulesetId: self.rulesetId, versionId: self.versionId)
    }
}
