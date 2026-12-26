public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2

extension GitHub.Path.Repos.Item.Issue {
    public struct Dependencies: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue {
    public var dependencies: GitHub.Path.Repos.Item.Issue.Dependencies { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber) }
}
