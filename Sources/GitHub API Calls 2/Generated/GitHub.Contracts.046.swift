public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path {
    public struct Repos: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var repos: GitHub.Path.Repos { .init(contract: contract) }
}
