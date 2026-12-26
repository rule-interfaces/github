public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Insights.Api.TimeStats {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let actorType: Swift.String
        package let actorId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Insights.Api.TimeStats {
    public func callAsFunction(_ actorType: Swift.String, _ actorId: Int64) -> GitHub.Path.Orgs.Item.Insights.Api.TimeStats.Item {
        .init(contract: contract, org: org, actorType: actorType, actorId: actorId)
    }
}

extension GitHub.Path.Orgs.Item.Insights.Api.TimeStats.Item {
    public func list(
        minTimestamp: Swift.String,
        timestampIncrement: Swift.String,
        maxTimestamp: Swift.String? = nil
    ) async throws(GitHub.Failure) -> [GitHubContracts2.Orgs.Insights.Api.TimeStats.Reply.ListOrgActorType] {
        try await self.contract.orgs.insights.api.timeStats.list(
            org: self.org,
            actorType: self.actorType,
            actorId: self.actorId,
            GitHubContracts2.Orgs.Insights.Api.TimeStats.Request.ListOrgActorTypeQuery(minTimestamp: minTimestamp, timestampIncrement: timestampIncrement, maxTimestamp: maxTimestamp)
        )
    }
}
