public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Rulesets {
    public struct RuleSuites: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Rulesets {
    public var ruleSuites: GitHub.Path.Orgs.Item.Rulesets.RuleSuites { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Rulesets.RuleSuites {
    public func list(
        ref: Swift.String? = nil,
        repositoryName: Swift.String? = nil,
        timePeriod: GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.ListQuery.TimePeriod? = nil,
        actorName: Swift.String? = nil,
        ruleSuiteResult: GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.ListQuery.RuleSuiteResult? = nil,
        evaluateStatus: GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.ListQuery.EvaluateStatus? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHubContracts3.Orgs.Rulesets.RuleSuites.Reply.List] {
        try await self.contract.orgs.rulesets.ruleSuites.list(
            org: self.org,
            GitHubContracts3.Orgs.Rulesets.RuleSuites.Request.ListQuery(
                ref: ref,
                repositoryName: repositoryName,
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
