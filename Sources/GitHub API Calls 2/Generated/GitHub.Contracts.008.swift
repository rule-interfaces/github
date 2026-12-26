public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Migration {
    public struct Archive: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let migrationId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Migration {
    public var archive: GitHub.Path.Orgs.Item.Migration.Archive { .init(contract: contract, org: org, migrationId: migrationId) }
}

extension GitHub.Path.Orgs.Item.Migration.Archive {
    public func get() async throws(GitHub.Failure) { _ = try await self.contract.orgs.migrations.archive.get(org: self.org, migrationId: self.migrationId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.migrations.archive.delete(org: self.org, migrationId: self.migrationId) }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.orgs.migrations.archive.get(org: self.org, migrationId: self.migrationId)
    }
}
