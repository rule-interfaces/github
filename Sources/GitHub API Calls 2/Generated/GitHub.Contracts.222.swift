public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Git {
    public struct Tag: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let tagSha: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Git {
    public func tag(_ tagSha: Swift.String) -> GitHub.Path.Repos.Item.Git.Tag { .init(contract: contract, owner: owner, repo: repo, tagSha: tagSha) }
}

extension GitHub.Path.Repos.Item.Git.Tag {
    public func get() async throws(GitHub.Failure) -> GitHub.GitTag { try await self.contract.repos.git.tags.get(owner: self.owner, repo: self.repo, tagSha: self.tagSha) }
}
