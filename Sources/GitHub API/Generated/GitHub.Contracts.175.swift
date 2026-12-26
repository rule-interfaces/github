public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.User.Migration {
    public struct Repo: Sendable {
        package let contract: GitHubContracts.API
        package let migrationId: Int64
        package let repoName: Swift.String
    }
}

extension GitHub.Path.User.Migration {
    public func repo(_ repoName: Swift.String) -> GitHub.Path.User.Migration.Repo { .init(contract: contract, migrationId: migrationId, repoName: repoName) }
}
