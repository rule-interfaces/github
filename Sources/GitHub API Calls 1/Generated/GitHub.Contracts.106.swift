public import GitHub

extension GitHub.Path.Orgs.Item.Actions {
    public struct Oidc: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions {
    public var oidc: GitHub.Path.Orgs.Item.Actions.Oidc { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Oidc {
    public struct Customization: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Oidc {
    public var customization: GitHub.Path.Orgs.Item.Actions.Oidc.Customization { .init(contract: contract, org: org) }
}
