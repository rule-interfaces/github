public import GitHub

extension GitHub.Path.Orgs.Item {
    public struct Settings: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var settings: GitHub.Path.Orgs.Item.Settings { .init(contract: contract, org: org) }
}
