public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path {
    public struct Search: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var search: GitHub.Path.Search { .init(contract: contract) }
}
