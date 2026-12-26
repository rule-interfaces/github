public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.Ruleset {
    public struct Version: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let rulesetId: Int64
        package let versionId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Ruleset {
    public func version(_ versionId: Int64) -> GitHub.Path.Orgs.Item.Ruleset.Version { .init(contract: contract, org: org, rulesetId: rulesetId, versionId: versionId) }
}

extension GitHub.Path.Orgs.Item.Ruleset.Version {
    public func get() async throws(GitHub.Failure) -> GitHub.RulesetVersionWithState {
        try await self.contract.orgs.rulesets.history.get(org: self.org, rulesetId: self.rulesetId, versionId: self.versionId)
    }
}
