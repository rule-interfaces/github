public import GitHub

extension GitHub.Path.Orgs.Item {
    public struct Insights: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var insights: GitHub.Path.Orgs.Item.Insights { .init(contract: contract, org: org) }
}
