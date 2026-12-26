public import GitHub

extension GitHub.Path.Orgs.Item.Attestations {
    public struct Digest: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Attestations {
    public var digest: GitHub.Path.Orgs.Item.Attestations.Digest { .init(contract: contract, org: org) }
}
