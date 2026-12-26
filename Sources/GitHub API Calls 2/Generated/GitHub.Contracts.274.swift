public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types

extension GitHub.Path.Repos.Item.Releases {
    public struct Latest: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Releases {
    public var latest: GitHub.Path.Repos.Item.Releases.Latest { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Releases.Latest {
    public func get() async throws(GitHub.Failure) -> GitHub.Release { try await self.contract.repos.releases.latest.get(owner: self.owner, repo: self.repo) }
}
