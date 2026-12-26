public import GitHub

extension GitHub.Path.Orgs.Item.Actions.Runners {
    public struct Deprecations: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Runners {
    public var deprecations: GitHub.Path.Orgs.Item.Actions.Runners.Deprecations { .init(contract: contract, org: org) }
}
