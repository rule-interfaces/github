public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item.Comment {
    public struct Reaction: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let commentId: Int64
        package let reactionId: Int64
    }
}

extension GitHub.Path.Repos.Item.Comment {
    public func reaction(_ reactionId: Int64) -> GitHub.Path.Repos.Item.Comment.Reaction { .init(contract: contract, owner: owner, repo: repo, commentId: commentId, reactionId: reactionId) }
}

extension GitHub.Path.Repos.Item.Comment.Reaction {
    public func delete() async throws(GitHub.Failure) {
        try await self.contract.repos.comments.reactions.delete(owner: self.owner, repo: self.repo, commentId: self.commentId, reactionId: self.reactionId)
    }
}
