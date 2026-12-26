public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item {
    public struct Git: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var git: GitHub.Path.Repos.Item.Git { .init(contract: contract, owner: owner, repo: repo) }
}
