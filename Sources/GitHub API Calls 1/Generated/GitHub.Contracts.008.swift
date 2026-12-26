public import GitHub

extension GitHub.Path.Agents {
    public struct Repo: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Agents {
    public func repo(_ owner: Swift.String, _ repo: Swift.String) -> GitHub.Path.Agents.Repo { .init(contract: contract, owner: owner, repo: repo) }
}
