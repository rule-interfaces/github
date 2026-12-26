public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Settings.ImmutableReleases {
    public struct Repositories: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Settings.ImmutableReleases {
    public var repositories: GitHub.Path.Orgs.Item.Settings.ImmutableReleases.Repositories { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Settings.ImmutableReleases.Repositories {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.Reply.List {
        try await self.contract.orgs.settings.immutableReleases.repositories.list(
            org: self.org,
            GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func replace(selectedRepositoryIds: [Int64]) async throws(GitHub.Failure) {
        try await self.contract.orgs.settings.immutableReleases.repositories.replace(
            org: self.org,
            GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.Request.ReplaceOrgRequest(selectedRepositoryIds: selectedRepositoryIds)
        )
    }
}
