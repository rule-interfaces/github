public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item.Actions.Oidc {
    public struct Customization: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions.Oidc {
    public var customization: GitHub.Path.Repos.Item.Actions.Oidc.Customization { .init(contract: contract, owner: owner, repo: repo) }
}
