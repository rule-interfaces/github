public import GitHub

extension GitHub.Path.Orgs.Item.Actions.Oidc.Customization {
    public struct Properties: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Oidc.Customization {
    public var properties: GitHub.Path.Orgs.Item.Actions.Oidc.Customization.Properties { .init(contract: contract, org: org) }
}
