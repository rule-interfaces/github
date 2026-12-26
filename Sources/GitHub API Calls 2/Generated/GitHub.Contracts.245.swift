public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types

extension GitHub.Path.Repos.Item.Issues.Comment {
    public struct Reaction: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let commentId: Int64
        package let reactionId: Int64
    }
}

extension GitHub.Path.Repos.Item.Issues.Comment {
    public func reaction(_ reactionId: Int64) -> GitHub.Path.Repos.Item.Issues.Comment.Reaction { .init(contract: contract, owner: owner, repo: repo, commentId: commentId, reactionId: reactionId) }
}

extension GitHub.Path.Repos.Item.Issues.Comment.Reaction {
    public func delete() async throws(GitHub.Failure) {
        try await self.contract.repos.issues.comments.reactions.delete(owner: self.owner, repo: self.repo, commentId: self.commentId, reactionId: self.reactionId)
    }
}
