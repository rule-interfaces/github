public import GitHub

extension GitHub.Path.Orgs.Item.Copilot.Metrics.Reports {
    public struct Organization28Day: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot.Metrics.Reports {
    public var organization28Day: GitHub.Path.Orgs.Item.Copilot.Metrics.Reports.Organization28Day { .init(contract: contract, org: org) }
}
