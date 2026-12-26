public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Rulesets {
    public struct RuleSuite: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let ruleSuiteId: Int64
    }
}

extension GitHub.Path.Repos.Item.Rulesets {
    public func ruleSuite(_ ruleSuiteId: Int64) -> GitHub.Path.Repos.Item.Rulesets.RuleSuite { .init(contract: contract, owner: owner, repo: repo, ruleSuiteId: ruleSuiteId) }
}

extension GitHub.Path.Repos.Item.Rulesets.RuleSuite {
    public func get(includeMetadata: Bool? = nil) async throws(GitHub.Failure) -> GitHub.RuleSuite {
        try await self.contract.repos.rulesets.ruleSuites.get(
            owner: self.owner,
            repo: self.repo,
            ruleSuiteId: self.ruleSuiteId,
            GitHubContracts7.Repos.Rulesets.RuleSuites.Request.GetQuery(includeMetadata: includeMetadata)
        )
    }
}
