public import GitHub

extension GitHub.Path.Orgs.Item.Settings {
    public struct NetworkSettings: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Settings {
    public var networkSettings: GitHub.Path.Orgs.Item.Settings.NetworkSettings { .init(contract: contract, org: org) }
}
