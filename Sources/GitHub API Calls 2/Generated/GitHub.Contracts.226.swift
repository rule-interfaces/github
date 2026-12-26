public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item {
    public struct ImmutableReleases: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var immutableReleases: GitHub.Path.Repos.Item.ImmutableReleases { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.ImmutableReleases {
    public func get() async throws(GitHub.Failure) -> GitHub.CheckImmutableReleases { try await self.contract.repos.immutableReleases.get(owner: self.owner, repo: self.repo) }

    public func replace() async throws(GitHub.Failure) { try await self.contract.repos.immutableReleases.replace(owner: self.owner, repo: self.repo) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.immutableReleases.delete(owner: self.owner, repo: self.repo) }
}
