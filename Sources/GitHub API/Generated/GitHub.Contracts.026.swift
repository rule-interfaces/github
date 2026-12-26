public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2

extension GitHub.Path.Repos.Item {
    public struct Commit: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let commitSha: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public func commit(_ commitSha: Swift.String) -> GitHub.Path.Repos.Item.Commit { .init(contract: contract, owner: owner, repo: repo, commitSha: commitSha) }
}
