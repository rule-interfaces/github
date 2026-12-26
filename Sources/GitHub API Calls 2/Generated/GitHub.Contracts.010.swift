public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Migration {
    public struct Repositories: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let migrationId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Migration {
    public var repositories: GitHub.Path.Orgs.Item.Migration.Repositories { .init(contract: contract, org: org, migrationId: migrationId) }
}

extension GitHub.Path.Orgs.Item.Migration.Repositories {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.MinimalRepository] {
        try await self.contract.orgs.migrations.repositories.list(
            org: self.org,
            migrationId: self.migrationId,
            GitHubContracts2.Orgs.Migrations.Repositories.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Migrations.Repositories.Reply.ListHeaders, [GitHub.MinimalRepository]> {
        try await self.contract.orgs.migrations.repositories.list(
            org: self.org,
            migrationId: self.migrationId,
            GitHubContracts2.Orgs.Migrations.Repositories.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
