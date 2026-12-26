public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.User {
    public struct Migration: Sendable {
        package let contract: GitHubContracts.API
        package let migrationId: Int64
    }
}

extension GitHub.Path.User {
    public func migration(_ migrationId: Int64) -> GitHub.Path.User.Migration { .init(contract: contract, migrationId: migrationId) }
}

extension GitHub.Path.User.Migration {
    public func get(exclude: [Swift.String]? = nil) async throws(GitHub.Failure) -> GitHub.Migration {
        try await self.contract.user.migrations.get(migrationId: self.migrationId, GitHubContracts10.User.Migrations.Request.GetQuery(exclude: exclude))
    }
}
