public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Enterprise.Actions {
    public struct Oidc: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Actions {
    public var oidc: GitHub.Path.Enterprise.Actions.Oidc { .init(contract: contract, enterprise: enterprise) }
}
