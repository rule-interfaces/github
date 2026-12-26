public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Ruleset {
    public struct History: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let rulesetId: Int64
    }
}

extension GitHub.Path.Repos.Item.Ruleset {
    public var history: GitHub.Path.Repos.Item.Ruleset.History { .init(contract: contract, owner: owner, repo: repo, rulesetId: rulesetId) }
}

extension GitHub.Path.Repos.Item.Ruleset.History {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.RulesetVersion] {
        try await self.contract.repos.rulesets.history.list(
            owner: self.owner,
            repo: self.repo,
            rulesetId: self.rulesetId,
            GitHubContracts7.Repos.Rulesets.History.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
