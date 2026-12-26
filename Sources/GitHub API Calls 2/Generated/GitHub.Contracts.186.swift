public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item {
    public struct Dependabot: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var dependabot: GitHub.Path.Repos.Item.Dependabot { .init(contract: contract, owner: owner, repo: repo) }
}
