public import GitHub

extension GitHub.Path.Orgs.Item {
    public struct Agents: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var agents: GitHub.Path.Orgs.Item.Agents { .init(contract: contract, org: org) }
}
