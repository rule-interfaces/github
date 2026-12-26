public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types

extension GitHub.Path.Repos.Item.Issues {
    public struct Comment: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let commentId: Int64
    }
}

extension GitHub.Path.Repos.Item.Issues {
    public func comment(_ commentId: Int64) -> GitHub.Path.Repos.Item.Issues.Comment { .init(contract: contract, owner: owner, repo: repo, commentId: commentId) }
}

extension GitHub.Path.Repos.Item.Issues.Comment {
    public func get() async throws(GitHub.Failure) -> GitHub.IssueComment { try await self.contract.repos.issues.comments.get(owner: self.owner, repo: self.repo, commentId: self.commentId) }

    public func update(body: Swift.String) async throws(GitHub.Failure) -> GitHub.IssueComment {
        try await self.contract.repos.issues.comments.update(owner: self.owner, repo: self.repo, commentId: self.commentId, GitHubContracts6.Repos.Issues.Comments.Request.Update(body: body))
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.issues.comments.delete(owner: self.owner, repo: self.repo, commentId: self.commentId) }
}
