public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item.Actions {
    public struct Cache: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions {
    public var cache: GitHub.Path.Repos.Item.Actions.Cache { .init(contract: contract, owner: owner, repo: repo) }
}
