public import GitHub

extension GitHub.Path.Orgs.Item.Copilot.Metrics {
    public struct Reports: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot.Metrics {
    public var reports: GitHub.Path.Orgs.Item.Copilot.Metrics.Reports { .init(contract: contract, org: org) }
}
