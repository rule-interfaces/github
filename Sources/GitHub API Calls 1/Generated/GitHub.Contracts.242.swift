public import GitHub

extension GitHub.Path.Orgs.Item.Insights {
    public struct Api: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Insights {
    public var api: GitHub.Path.Orgs.Item.Insights.Api { .init(contract: contract, org: org) }
}
