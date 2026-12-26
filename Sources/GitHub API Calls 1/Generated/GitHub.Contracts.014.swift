public import GitHub

extension GitHub.Path.Agents.Repo {
    public struct Pulls: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Agents.Repo {
    public var pulls: GitHub.Path.Agents.Repo.Pulls { .init(contract: contract, owner: owner, repo: repo) }
}
