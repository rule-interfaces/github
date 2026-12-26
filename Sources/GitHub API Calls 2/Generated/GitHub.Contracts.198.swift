public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item.DependencyGraph {
    public struct Compare: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.DependencyGraph {
    public var compare: GitHub.Path.Repos.Item.DependencyGraph.Compare { .init(contract: contract, owner: owner, repo: repo) }
}
