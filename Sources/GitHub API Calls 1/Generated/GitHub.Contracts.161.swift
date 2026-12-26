public import GitHub

extension GitHub.Path.Orgs.Item {
    public struct Artifacts: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var artifacts: GitHub.Path.Orgs.Item.Artifacts { .init(contract: contract, org: org) }
}
