public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.User {
    public struct Email: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var email: GitHub.Path.User.Email { .init(contract: contract) }
}
