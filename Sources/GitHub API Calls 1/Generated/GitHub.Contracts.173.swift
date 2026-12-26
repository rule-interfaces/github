public import GitHub

extension GitHub.Path.Orgs.Item {
    public struct Attestations: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var attestations: GitHub.Path.Orgs.Item.Attestations { .init(contract: contract, org: org) }
}
