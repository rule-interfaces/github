public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item.Rules {
    public struct Branches: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Rules {
    public var branches: GitHub.Path.Repos.Item.Rules.Branches { .init(contract: contract, owner: owner, repo: repo) }
}
