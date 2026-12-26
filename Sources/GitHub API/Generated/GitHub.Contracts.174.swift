public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User.Migration {
    public struct Repositories: Sendable {
        package let contract: GitHubContracts.API
        package let migrationId: Int64
    }
}

extension GitHub.Path.User.Migration {
    public var repositories: GitHub.Path.User.Migration.Repositories { .init(contract: contract, migrationId: migrationId) }
}

extension GitHub.Path.User.Migration.Repositories {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.MinimalRepository] {
        try await self.contract.user.migrations.repositories.list(migrationId: self.migrationId, GitHubContracts10.User.Migrations.Repositories.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Migrations.Repositories.Reply.ListHeaders, [GitHub.MinimalRepository]> {
        try await self.contract.user.migrations.repositories.list(migrationId: self.migrationId, GitHubContracts10.User.Migrations.Repositories.Request.ListQuery(perPage: perPage, page: page))
    }
}
