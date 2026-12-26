public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Git.Refs {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let ref: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Git.Refs {
    public func callAsFunction(_ ref: Swift.String) -> GitHub.Path.Repos.Item.Git.Refs.Item { .init(contract: contract, owner: owner, repo: repo, ref: ref) }
}

extension GitHub.Path.Repos.Item.Git.Refs.Item {
    public func update(sha: Swift.String, force: Bool? = nil) async throws(GitHub.Failure) -> GitHub.GitRef {
        try await self.contract.repos.git.refs.update(owner: self.owner, repo: self.repo, ref: self.ref, GitHubContracts6.Repos.Git.Refs.Request.Update(sha: sha, force: force))
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.git.refs.delete(owner: self.owner, repo: self.repo, ref: self.ref) }
}
