public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Enterprise.Actions.Oidc.Customization {
    public struct Properties: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Actions.Oidc.Customization {
    public var properties: GitHub.Path.Enterprise.Actions.Oidc.Customization.Properties { .init(contract: contract, enterprise: enterprise) }
}
