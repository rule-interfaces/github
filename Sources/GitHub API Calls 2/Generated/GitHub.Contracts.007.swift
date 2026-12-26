public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item {
    public struct Migration: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let migrationId: Int64
    }
}

extension GitHub.Path.Orgs.Item {
    public func migration(_ migrationId: Int64) -> GitHub.Path.Orgs.Item.Migration { .init(contract: contract, org: org, migrationId: migrationId) }
}

extension GitHub.Path.Orgs.Item.Migration {
    public func get(exclude: [Swift.String]? = nil) async throws(GitHub.Failure) -> GitHub.Migration {
        try await self.contract.orgs.migrations.get(org: self.org, migrationId: self.migrationId, GitHubContracts2.Orgs.Migrations.Request.GetQuery(exclude: exclude))
    }
}
