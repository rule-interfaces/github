public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Insights.Api {
    public struct SubjectStats: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Insights.Api {
    public var subjectStats: GitHub.Path.Orgs.Item.Insights.Api.SubjectStats { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Insights.Api.SubjectStats {
    public func list(
        minTimestamp: Swift.String,
        maxTimestamp: Swift.String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        direction: GitHubContracts2.Orgs.Insights.Api.SubjectStats.Request.ListQuery.Direction? = nil,
        sort: [GitHubContracts2.Orgs.Insights.Api.SubjectStats.Request.ListQuery.Sort]? = nil,
        subjectNameSubstring: Swift.String? = nil
    ) async throws(GitHub.Failure) -> [GitHubContracts2.Orgs.Insights.Api.SubjectStats.Reply.List] {
        try await self.contract.orgs.insights.api.subjectStats.list(
            org: self.org,
            GitHubContracts2.Orgs.Insights.Api.SubjectStats.Request.ListQuery(
                minTimestamp: minTimestamp,
                maxTimestamp: maxTimestamp,
                page: page,
                perPage: perPage,
                direction: direction,
                sort: sort,
                subjectNameSubstring: subjectNameSubstring
            )
        )
    }
}
