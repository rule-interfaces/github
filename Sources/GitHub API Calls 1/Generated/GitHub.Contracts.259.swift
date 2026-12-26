public import GitHub

extension GitHub.Path.Orgs.Item.InteractionLimits {
    public struct Pulls: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.InteractionLimits {
    public var pulls: GitHub.Path.Orgs.Item.InteractionLimits.Pulls { .init(contract: contract, org: org) }
}
