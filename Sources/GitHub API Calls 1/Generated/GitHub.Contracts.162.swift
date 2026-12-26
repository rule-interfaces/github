public import GitHub

extension GitHub.Path.Orgs.Item.Artifacts {
    public struct Metadata: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Artifacts {
    public var metadata: GitHub.Path.Orgs.Item.Artifacts.Metadata { .init(contract: contract, org: org) }
}
