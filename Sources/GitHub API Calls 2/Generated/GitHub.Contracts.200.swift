public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item.DependencyGraph.Sbom {
    public struct FetchReport: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.DependencyGraph.Sbom {
    public var fetchReport: GitHub.Path.Repos.Item.DependencyGraph.Sbom.FetchReport { .init(contract: contract, owner: owner, repo: repo) }
}
