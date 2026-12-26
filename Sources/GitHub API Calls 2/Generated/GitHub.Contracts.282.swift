public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types

extension GitHub.Path.Repos.Item.Rulesets {
    public struct RuleSuites: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Rulesets {
    public var ruleSuites: GitHub.Path.Repos.Item.Rulesets.RuleSuites { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Rulesets.RuleSuites {
    public func list(
        ref: Swift.String? = nil,
        timePeriod: GitHubContracts7.Repos.Rulesets.RuleSuites.Request.ListQuery.TimePeriod? = nil,
        actorName: Swift.String? = nil,
        ruleSuiteResult: GitHubContracts7.Repos.Rulesets.RuleSuites.Request.ListQuery.RuleSuiteResult? = nil,
        evaluateStatus: GitHubContracts7.Repos.Rulesets.RuleSuites.Request.ListQuery.EvaluateStatus? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHubContracts7.Repos.Rulesets.RuleSuites.Reply.List] {
        try await self.contract.repos.rulesets.ruleSuites.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.Rulesets.RuleSuites.Request.ListQuery(
                ref: ref,
                timePeriod: timePeriod,
                actorName: actorName,
                ruleSuiteResult: ruleSuiteResult,
                evaluateStatus: evaluateStatus,
                perPage: perPage,
                page: page
            )
        )
    }
}
