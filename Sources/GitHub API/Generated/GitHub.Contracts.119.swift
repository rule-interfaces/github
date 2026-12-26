public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path {
    public struct Teams: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var teams: GitHub.Path.Teams { .init(contract: contract) }
}
