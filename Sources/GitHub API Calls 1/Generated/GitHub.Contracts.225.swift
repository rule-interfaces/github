public import GitHub

extension GitHub.Path.Orgs.Item.Copilot {
    public struct Policies: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot {
    public var policies: GitHub.Path.Orgs.Item.Copilot.Policies { .init(contract: contract, org: org) }
}
