public import GitHub

extension GitHub.Path.Orgs.Item.Insights.Api {
    public struct RouteStats: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Insights.Api {
    public var routeStats: GitHub.Path.Orgs.Item.Insights.Api.RouteStats { .init(contract: contract, org: org) }
}
