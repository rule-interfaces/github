public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Git {
    public struct Tree: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let treeSha: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Git {
    public func tree(_ treeSha: Swift.String) -> GitHub.Path.Repos.Item.Git.Tree { .init(contract: contract, owner: owner, repo: repo, treeSha: treeSha) }
}

extension GitHub.Path.Repos.Item.Git.Tree {
    public func get(recursive: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.GitTree {
        try await self.contract.repos.git.trees.get(owner: self.owner, repo: self.repo, treeSha: self.treeSha, GitHubContracts6.Repos.Git.Trees.Request.GetQuery(recursive: recursive))
    }
}
