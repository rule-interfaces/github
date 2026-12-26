public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item {
    public struct Stats: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var stats: GitHub.Path.Repos.Item.Stats { .init(contract: contract, owner: owner, repo: repo) }
}
