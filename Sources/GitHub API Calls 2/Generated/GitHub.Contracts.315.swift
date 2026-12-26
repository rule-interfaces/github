public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item {
    public struct Traffic: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var traffic: GitHub.Path.Repos.Item.Traffic { .init(contract: contract, owner: owner, repo: repo) }
}
