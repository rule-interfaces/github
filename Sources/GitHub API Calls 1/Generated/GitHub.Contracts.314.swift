public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Settings {
    public struct ImmutableReleases: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Settings {
    public var immutableReleases: GitHub.Path.Orgs.Item.Settings.ImmutableReleases { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Settings.ImmutableReleases {
    public func get() async throws(GitHub.Failure) -> GitHub.ImmutableReleasesOrganizationSettings { try await self.contract.orgs.settings.immutableReleases.get(org: self.org) }

    public func replace(
        enforcedRepositories: GitHubContracts3.Orgs.Settings.ImmutableReleases.Request.Replace.EnforcedRepositories,
        selectedRepositoryIds: [Int64]? = nil
    ) async throws(GitHub.Failure) {
        try await self.contract.orgs.settings.immutableReleases.replace(
            org: self.org,
            GitHubContracts3.Orgs.Settings.ImmutableReleases.Request.Replace(enforcedRepositories: enforcedRepositories, selectedRepositoryIds: selectedRepositoryIds)
        )
    }
}
