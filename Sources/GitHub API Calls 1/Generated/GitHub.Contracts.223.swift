public import GitHub

extension GitHub.Path.Orgs.Item.Copilot.Metrics.Reports {
    public struct Users28Day: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot.Metrics.Reports {
    public var users28Day: GitHub.Path.Orgs.Item.Copilot.Metrics.Reports.Users28Day { .init(contract: contract, org: org) }
}
