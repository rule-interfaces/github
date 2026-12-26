public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Insights.Api.SummaryStats {
    public struct User: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let userId: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Insights.Api.SummaryStats {
    public func user(_ userId: Swift.String) -> GitHub.Path.Orgs.Item.Insights.Api.SummaryStats.User { .init(contract: contract, org: org, userId: userId) }
}

extension GitHub.Path.Orgs.Item.Insights.Api.SummaryStats.User {
    public func get(minTimestamp: Swift.String, maxTimestamp: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.ApiInsightsSummaryStats {
        try await self.contract.orgs.insights.api.summaryStats.users.get(
            org: self.org,
            userId: self.userId,
            GitHubContracts2.Orgs.Insights.Api.SummaryStats.Users.Request.GetQuery(minTimestamp: minTimestamp, maxTimestamp: maxTimestamp)
        )
    }
}
