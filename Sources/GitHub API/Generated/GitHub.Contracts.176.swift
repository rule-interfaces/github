public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.User.Migration.Repo {
    public struct Lock: Sendable {
        package let contract: GitHubContracts.API
        package let migrationId: Int64
        package let repoName: Swift.String
    }
}

extension GitHub.Path.User.Migration.Repo {
    public var lock: GitHub.Path.User.Migration.Repo.Lock { .init(contract: contract, migrationId: migrationId, repoName: repoName) }
}

extension GitHub.Path.User.Migration.Repo.Lock {
    public func delete() async throws(GitHub.Failure) { try await self.contract.user.migrations.repos.lock.delete(migrationId: self.migrationId, repoName: self.repoName) }
}
