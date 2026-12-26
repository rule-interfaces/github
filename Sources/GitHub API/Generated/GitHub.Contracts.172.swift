public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User.Migration {
    public struct Archive: Sendable {
        package let contract: GitHubContracts.API
        package let migrationId: Int64
    }
}

extension GitHub.Path.User.Migration {
    public var archive: GitHub.Path.User.Migration.Archive { .init(contract: contract, migrationId: migrationId) }
}

extension GitHub.Path.User.Migration.Archive {
    public func get() async throws(GitHub.Failure) { _ = try await self.contract.user.migrations.archive.get(migrationId: self.migrationId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.user.migrations.archive.delete(migrationId: self.migrationId) }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.user.migrations.archive.get(migrationId: self.migrationId)
    }
}
