public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item.Actions {
    public struct Oidc: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions {
    public var oidc: GitHub.Path.Repos.Item.Actions.Oidc { .init(contract: contract, owner: owner, repo: repo) }
}
