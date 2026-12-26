public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Pull {
    public struct Comment: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let pullNumber: Int64
        package let commentId: Int64
    }
}

extension GitHub.Path.Repos.Item.Pull {
    public func comment(_ commentId: Int64) -> GitHub.Path.Repos.Item.Pull.Comment { .init(contract: contract, owner: owner, repo: repo, pullNumber: pullNumber, commentId: commentId) }
}

extension GitHub.Path.Repos.Item.Pull.Comment {
    public func replies(body: Swift.String) async throws(GitHub.Failure) -> GitHub.PullRequestReviewComment {
        try await self.contract.repos.pulls.comments.replies(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            commentId: self.commentId,
            GitHubContracts7.Repos.Pulls.Comments.Request.Replies(body: body)
        ).body
    }

    public func repliesReply(body: Swift.String) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Pulls.Comments.Reply.RepliesHeaders, GitHub.PullRequestReviewComment> {
        try await self.contract.repos.pulls.comments.replies(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            commentId: self.commentId,
            GitHubContracts7.Repos.Pulls.Comments.Request.Replies(body: body)
        )
    }
}
