public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item.Git {
    public struct MatchingRefs: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Git {
    public var matchingRefs: GitHub.Path.Repos.Item.Git.MatchingRefs { .init(contract: contract, owner: owner, repo: repo) }
}
