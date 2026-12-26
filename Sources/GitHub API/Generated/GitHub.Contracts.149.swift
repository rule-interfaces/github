public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User {
    public struct Migrations: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var migrations: GitHub.Path.User.Migrations { .init(contract: contract) }
}

extension GitHub.Path.User.Migrations {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Migration] {
        try await self.contract.user.migrations.list(GitHubContracts10.User.Migrations.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func create(
        repositories: [Swift.String],
        lockRepositories: Bool? = nil,
        excludeMetadata: Bool? = nil,
        excludeGitData: Bool? = nil,
        excludeAttachments: Bool? = nil,
        excludeReleases: Bool? = nil,
        excludeOwnerProjects: Bool? = nil,
        orgMetadataOnly: Bool? = nil,
        exclude: [Swift.String]? = nil
    ) async throws(GitHub.Failure) -> GitHub.Migration {
        try await self.contract.user.migrations.create(
            GitHubContracts10.User.Migrations.Request.Create(
                repositories: repositories,
                lockRepositories: lockRepositories,
                excludeMetadata: excludeMetadata,
                excludeGitData: excludeGitData,
                excludeAttachments: excludeAttachments,
                excludeReleases: excludeReleases,
                excludeOwnerProjects: excludeOwnerProjects,
                orgMetadataOnly: orgMetadataOnly,
                exclude: exclude
            )
        )
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Migrations.Reply.ListHeaders, [GitHub.Migration]> {
        try await self.contract.user.migrations.list(GitHubContracts10.User.Migrations.Request.ListQuery(perPage: perPage, page: page))
    }
}
