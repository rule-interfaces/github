public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Settings.ImmutableReleases {
    public struct Repository: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let repositoryId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Settings.ImmutableReleases {
    public func repository(_ repositoryId: Int64) -> GitHub.Path.Orgs.Item.Settings.ImmutableReleases.Repository { .init(contract: contract, org: org, repositoryId: repositoryId) }
}

extension GitHub.Path.Orgs.Item.Settings.ImmutableReleases.Repository {
    public func replace() async throws(GitHub.Failure) { try await self.contract.orgs.settings.immutableReleases.repositories.replace(org: self.org, repositoryId: self.repositoryId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.settings.immutableReleases.repositories.delete(org: self.org, repositoryId: self.repositoryId) }
}
