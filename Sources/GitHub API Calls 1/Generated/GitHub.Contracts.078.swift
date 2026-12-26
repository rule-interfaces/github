public import GitHub

extension GitHub.Path.Organizations.Item.Actions {
    public struct Cache: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Organizations.Item.Actions {
    public var cache: GitHub.Path.Organizations.Item.Actions.Cache { .init(contract: contract, org: org) }
}
