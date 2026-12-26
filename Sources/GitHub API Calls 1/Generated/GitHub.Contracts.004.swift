public import GitHub

extension GitHub.Path {
    public struct Agents: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var agents: GitHub.Path.Agents { .init(contract: contract) }
}
