public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Insights.Api {
    public struct User: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let userId: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Insights.Api {
    public func user(_ userId: Swift.String) -> GitHub.Path.Orgs.Item.Insights.Api.User { .init(contract: contract, org: org, userId: userId) }
}

extension GitHub.Path.Orgs.Item.Insights.Api.User {
    public func list(
        minTimestamp: Swift.String,
        maxTimestamp: Swift.String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        direction: GitHubContracts2.Orgs.Insights.Api.UserStats.Request.ListQuery.Direction? = nil,
        sort: [GitHubContracts2.Orgs.Insights.Api.UserStats.Request.ListQuery.Sort]? = nil,
        actorNameSubstring: Swift.String? = nil
    ) async throws(GitHub.Failure) -> [GitHubContracts2.Orgs.Insights.Api.UserStats.Reply.List] {
        try await self.contract.orgs.insights.api.userStats.list(
            org: self.org,
            userId: self.userId,
            GitHubContracts2.Orgs.Insights.Api.UserStats.Request.ListQuery(
                minTimestamp: minTimestamp,
                maxTimestamp: maxTimestamp,
                page: page,
                perPage: perPage,
                direction: direction,
                sort: sort,
                actorNameSubstring: actorNameSubstring
            )
        )
    }
}
