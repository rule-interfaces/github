public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item.Releases {
    public struct Assets: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Releases {
    public var assets: GitHub.Path.Repos.Item.Releases.Assets { .init(contract: contract, owner: owner, repo: repo) }
}
