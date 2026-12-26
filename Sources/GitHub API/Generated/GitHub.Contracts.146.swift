public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.User {
    public struct Memberships: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var memberships: GitHub.Path.User.Memberships { .init(contract: contract) }
}
