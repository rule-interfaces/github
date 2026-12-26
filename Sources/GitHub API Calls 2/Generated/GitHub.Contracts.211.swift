public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Git {
    public struct Commits: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Git {
    public var commits: GitHub.Path.Repos.Item.Git.Commits { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Git.Commits {
    public func create(
        message: Swift.String,
        tree: Swift.String,
        parents: [Swift.String]? = nil,
        author: GitHubContracts6.Repos.Git.Commits.Request.Create.Author? = nil,
        committer: GitHubContracts6.Repos.Git.Commits.Request.Create.Committer? = nil,
        signature: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.GitCommit {
        try await self.contract.repos.git.commits.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Git.Commits.Request.Create(message: message, tree: tree, parents: parents, author: author, committer: committer, signature: signature)
        ).body
    }

    public func createReply(
        message: Swift.String,
        tree: Swift.String,
        parents: [Swift.String]? = nil,
        author: GitHubContracts6.Repos.Git.Commits.Request.Create.Author? = nil,
        committer: GitHubContracts6.Repos.Git.Commits.Request.Create.Committer? = nil,
        signature: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Git.Commits.Reply.CreateHeaders, GitHub.GitCommit> {
        try await self.contract.repos.git.commits.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Git.Commits.Request.Create(message: message, tree: tree, parents: parents, author: author, committer: committer, signature: signature)
        )
    }
}
