public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.User {
    public struct Docker: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var docker: GitHub.Path.User.Docker { .init(contract: contract) }
}
