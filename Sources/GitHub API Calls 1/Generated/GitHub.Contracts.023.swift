public import GitHub

extension GitHub.Path.Agents.Repo {
    public struct Pull: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let pullNumber: Int64
    }
}

extension GitHub.Path.Agents.Repo {
    public func pull(_ pullNumber: Int64) -> GitHub.Path.Agents.Repo.Pull { .init(contract: contract, owner: owner, repo: repo, pullNumber: pullNumber) }
}
