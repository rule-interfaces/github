public import GitHub

extension GitHub.Path.Orgs.Item {
    public struct Actions: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var actions: GitHub.Path.Orgs.Item.Actions { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions {
    public struct Cache: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions {
    public var cache: GitHub.Path.Orgs.Item.Actions.Cache { .init(contract: contract, org: org) }
}
