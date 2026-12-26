public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item.Actions.Runners {
    public struct Deprecations: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions.Runners {
    public var deprecations: GitHub.Path.Repos.Item.Actions.Runners.Deprecations { .init(contract: contract, owner: owner, repo: repo) }
}
