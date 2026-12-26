public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types

extension GitHub.Path.Repos.Item.Releases {
    public struct Tag: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let tag: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Releases {
    public func tag(_ tag: Swift.String) -> GitHub.Path.Repos.Item.Releases.Tag { .init(contract: contract, owner: owner, repo: repo, tag: tag) }
}

extension GitHub.Path.Repos.Item.Releases.Tag {
    public func get() async throws(GitHub.Failure) -> GitHub.Release { try await self.contract.repos.releases.tags.get(owner: self.owner, repo: self.repo, tag: self.tag) }
}
