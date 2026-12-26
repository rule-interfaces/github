public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item.Copilot {
    public struct CloudAgent: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Copilot {
    public var cloudAgent: GitHub.Path.Repos.Item.Copilot.CloudAgent { .init(contract: contract, owner: owner, repo: repo) }
}
