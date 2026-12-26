public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.User.Migration {
    public struct Repos: Sendable {
        package let contract: GitHubContracts.API
        package let migrationId: Int64
    }
}

extension GitHub.Path.User.Migration {
    public var repos: GitHub.Path.User.Migration.Repos { .init(contract: contract, migrationId: migrationId) }
}
