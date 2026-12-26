public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Insights.Api.RouteStats {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let actorType: Swift.String
        package let actorId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Insights.Api.RouteStats {
    public func callAsFunction(_ actorType: Swift.String, _ actorId: Int64) -> GitHub.Path.Orgs.Item.Insights.Api.RouteStats.Item {
        .init(contract: contract, org: org, actorType: actorType, actorId: actorId)
    }
}

extension GitHub.Path.Orgs.Item.Insights.Api.RouteStats.Item {
    public func list(
        minTimestamp: Swift.String,
        maxTimestamp: Swift.String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        direction: GitHubContracts2.Orgs.Insights.Api.RouteStats.Request.ListQuery.Direction? = nil,
        sort: [GitHubContracts2.Orgs.Insights.Api.RouteStats.Request.ListQuery.Sort]? = nil,
        apiRouteSubstring: Swift.String? = nil
    ) async throws(GitHub.Failure) -> [GitHubContracts2.Orgs.Insights.Api.RouteStats.Reply.List] {
        try await self.contract.orgs.insights.api.routeStats.list(
            org: self.org,
            actorType: self.actorType,
            actorId: self.actorId,
            GitHubContracts2.Orgs.Insights.Api.RouteStats.Request.ListQuery(
                minTimestamp: minTimestamp,
                maxTimestamp: maxTimestamp,
                page: page,
                perPage: perPage,
                direction: direction,
                sort: sort,
                apiRouteSubstring: apiRouteSubstring
            )
        )
    }
}
