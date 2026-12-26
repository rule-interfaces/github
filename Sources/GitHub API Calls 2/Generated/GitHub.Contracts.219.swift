public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Git {
    public struct Trees: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Git {
    public var trees: GitHub.Path.Repos.Item.Git.Trees { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Git.Trees {
    public func create(tree: [GitHubContracts6.Repos.Git.Trees.Request.Create.Tree], baseTree: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.GitTree {
        try await self.contract.repos.git.trees.create(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Git.Trees.Request.Create(tree: tree, baseTree: baseTree)).body
    }

    public func createReply(
        tree: [GitHubContracts6.Repos.Git.Trees.Request.Create.Tree],
        baseTree: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Git.Trees.Reply.CreateHeaders, GitHub.GitTree> {
        try await self.contract.repos.git.trees.create(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Git.Trees.Request.Create(tree: tree, baseTree: baseTree))
    }
}
