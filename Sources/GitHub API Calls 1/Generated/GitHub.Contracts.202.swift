public import GitHub

extension GitHub.Path.Orgs.Item {
    public struct Copilot: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var copilot: GitHub.Path.Orgs.Item.Copilot { .init(contract: contract, org: org) }
}
