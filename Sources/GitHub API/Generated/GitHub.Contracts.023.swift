public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item {
    public struct Comment: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let commentId: Int64
    }
}

extension GitHub.Path.Repos.Item {
    public func comment(_ commentId: Int64) -> GitHub.Path.Repos.Item.Comment { .init(contract: contract, owner: owner, repo: repo, commentId: commentId) }
}

extension GitHub.Path.Repos.Item.Comment {
    public func get() async throws(GitHub.Failure) -> GitHub.CommitComment { try await self.contract.repos.comments.get(owner: self.owner, repo: self.repo, commentId: self.commentId) }

    public func update(body: Swift.String) async throws(GitHub.Failure) -> GitHub.CommitComment {
        try await self.contract.repos.comments.update(owner: self.owner, repo: self.repo, commentId: self.commentId, GitHubContracts5.Repos.Comments.Request.Update(body: body))
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.comments.delete(owner: self.owner, repo: self.repo, commentId: self.commentId) }
}
