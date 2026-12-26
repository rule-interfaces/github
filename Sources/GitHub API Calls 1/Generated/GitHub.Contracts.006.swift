public import GitHub

extension GitHub.Path.Agents {
    public struct Repos: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.Agents {
    public var repos: GitHub.Path.Agents.Repos { .init(contract: contract) }
}
