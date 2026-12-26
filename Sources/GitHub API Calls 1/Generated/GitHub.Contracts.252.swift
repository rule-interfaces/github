public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Insights.Api.TimeStats {
    public struct User: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let userId: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Insights.Api.TimeStats {
    public func user(_ userId: Swift.String) -> GitHub.Path.Orgs.Item.Insights.Api.TimeStats.User { .init(contract: contract, org: org, userId: userId) }
}

extension GitHub.Path.Orgs.Item.Insights.Api.TimeStats.User {
    public func list(
        minTimestamp: Swift.String,
        timestampIncrement: Swift.String,
        maxTimestamp: Swift.String? = nil
    ) async throws(GitHub.Failure) -> [GitHubContracts2.Orgs.Insights.Api.TimeStats.Users.Reply.List] {
        try await self.contract.orgs.insights.api.timeStats.users.list(
            org: self.org,
            userId: self.userId,
            GitHubContracts2.Orgs.Insights.Api.TimeStats.Users.Request.ListQuery(minTimestamp: minTimestamp, timestampIncrement: timestampIncrement, maxTimestamp: maxTimestamp)
        )
    }
}
