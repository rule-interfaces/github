public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Migration.Repo {
    public struct Lock: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let migrationId: Int64
        package let repoName: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Migration.Repo {
    public var lock: GitHub.Path.Orgs.Item.Migration.Repo.Lock { .init(contract: contract, org: org, migrationId: migrationId, repoName: repoName) }
}

extension GitHub.Path.Orgs.Item.Migration.Repo.Lock {
    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.migrations.repos.lock.delete(org: self.org, migrationId: self.migrationId, repoName: self.repoName) }
}
