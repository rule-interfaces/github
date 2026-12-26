public import GitHub

extension GitHub.Path.Orgs.Item.Insights.Api {
    public struct UserStats: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Insights.Api {
    public var userStats: GitHub.Path.Orgs.Item.Insights.Api.UserStats { .init(contract: contract, org: org) }
}
