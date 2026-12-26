public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Enterprise.Actions.Oidc {
    public struct Customization: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Actions.Oidc {
    public var customization: GitHub.Path.Enterprise.Actions.Oidc.Customization { .init(contract: contract, enterprise: enterprise) }
}
