public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Insights.Api {
    public struct TimeStats: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Insights.Api {
    public var timeStats: GitHub.Path.Orgs.Item.Insights.Api.TimeStats { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Insights.Api.TimeStats {
    public func list(
        minTimestamp: Swift.String,
        timestampIncrement: Swift.String,
        maxTimestamp: Swift.String? = nil
    ) async throws(GitHub.Failure) -> [GitHubContracts2.Orgs.Insights.Api.TimeStats.Reply.ListOrgQuery] {
        try await self.contract.orgs.insights.api.timeStats.list(
            org: self.org,
            GitHubContracts2.Orgs.Insights.Api.TimeStats.Request.ListOrgQuery(minTimestamp: minTimestamp, timestampIncrement: timestampIncrement, maxTimestamp: maxTimestamp)
        )
    }
}
