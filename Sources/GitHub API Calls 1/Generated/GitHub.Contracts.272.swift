public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item {
    public struct Migrations: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var migrations: GitHub.Path.Orgs.Item.Migrations { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Migrations {
    public func list(perPage: Int64? = nil, page: Int64? = nil, exclude: [Swift.String]? = nil) async throws(GitHub.Failure) -> [GitHub.Migration] {
        try await self.contract.orgs.migrations.list(org: self.org, GitHubContracts2.Orgs.Migrations.Request.ListQuery(perPage: perPage, page: page, exclude: exclude)).body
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
        try await self.contract.orgs.migrations.create(
            org: self.org,
            GitHubContracts2.Orgs.Migrations.Request.Create(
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

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil,
        exclude: [Swift.String]? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Migrations.Reply.ListHeaders, [GitHub.Migration]> {
        try await self.contract.orgs.migrations.list(org: self.org, GitHubContracts2.Orgs.Migrations.Request.ListQuery(perPage: perPage, page: page, exclude: exclude))
    }
}
