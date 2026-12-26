public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item.InteractionLimits {
    public struct Pulls: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.InteractionLimits {
    public var pulls: GitHub.Path.Repos.Item.InteractionLimits.Pulls { .init(contract: contract, owner: owner, repo: repo) }
}
