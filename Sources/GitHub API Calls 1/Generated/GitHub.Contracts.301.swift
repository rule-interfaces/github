public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.Rulesets {
    public struct RuleSuite: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let ruleSuiteId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Rulesets {
    public func ruleSuite(_ ruleSuiteId: Int64) -> GitHub.Path.Orgs.Item.Rulesets.RuleSuite { .init(contract: contract, org: org, ruleSuiteId: ruleSuiteId) }
}

extension GitHub.Path.Orgs.Item.Rulesets.RuleSuite {
    public func get(includeMetadata: Bool? = nil) async throws(GitHub.Failure) -> GitHub.RuleSuite {
        try await self.contract.orgs.rulesets.ruleSuites.get(org: self.org, ruleSuiteId: self.ruleSuiteId, GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.GetQuery(includeMetadata: includeMetadata))
    }
}
