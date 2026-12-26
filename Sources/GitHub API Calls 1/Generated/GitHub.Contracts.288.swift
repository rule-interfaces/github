public import GitHub

extension GitHub.Path.Orgs.Item {
    public struct Properties: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var properties: GitHub.Path.Orgs.Item.Properties { .init(contract: contract, org: org) }
}
