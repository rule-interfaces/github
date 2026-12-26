public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Insights.Api {
    public struct SummaryStats: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Insights.Api {
    public var summaryStats: GitHub.Path.Orgs.Item.Insights.Api.SummaryStats { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Insights.Api.SummaryStats {
    public func get(minTimestamp: Swift.String, maxTimestamp: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.ApiInsightsSummaryStats {
        try await self.contract.orgs.insights.api.summaryStats.get(
            org: self.org,
            GitHubContracts2.Orgs.Insights.Api.SummaryStats.Request.GetOrgQuery(minTimestamp: minTimestamp, maxTimestamp: maxTimestamp)
        )
    }
}
