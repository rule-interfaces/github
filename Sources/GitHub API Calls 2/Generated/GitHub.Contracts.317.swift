public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item.Traffic {
    public struct Popular: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Traffic {
    public var popular: GitHub.Path.Repos.Item.Traffic.Popular { .init(contract: contract, owner: owner, repo: repo) }
}
