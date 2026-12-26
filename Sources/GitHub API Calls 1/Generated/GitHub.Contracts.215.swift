public import GitHub

extension GitHub.Path.Orgs.Item.Copilot {
    public struct Metrics: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot {
    public var metrics: GitHub.Path.Orgs.Item.Copilot.Metrics { .init(contract: contract, org: org) }
}
