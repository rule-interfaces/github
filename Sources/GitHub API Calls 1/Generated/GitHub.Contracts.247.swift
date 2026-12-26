public import GitHub

extension GitHub.Path.Orgs.Item.Insights.Api.SummaryStats {
    public struct Users: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Insights.Api.SummaryStats {
    public var users: GitHub.Path.Orgs.Item.Insights.Api.SummaryStats.Users { .init(contract: contract, org: org) }
}
