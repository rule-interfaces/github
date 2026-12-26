public import GitHub

extension GitHub.Path.Orgs.Item.Actions.HostedRunners {
    public struct Images: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.HostedRunners {
    public var images: GitHub.Path.Orgs.Item.Actions.HostedRunners.Images { .init(contract: contract, org: org) }
}
