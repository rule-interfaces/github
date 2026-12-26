public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Pull.Review {
    public struct Comments: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let pullNumber: Int64
        package let reviewId: Int64
    }
}

extension GitHub.Path.Repos.Item.Pull.Review {
    public var comments: GitHub.Path.Repos.Item.Pull.Review.Comments { .init(contract: contract, owner: owner, repo: repo, pullNumber: pullNumber, reviewId: reviewId) }
}

extension GitHub.Path.Repos.Item.Pull.Review.Comments {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.ReviewComment] {
        try await self.contract.repos.pulls.reviews.comments.list(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            reviewId: self.reviewId,
            GitHubContracts7.Repos.Pulls.Reviews.Comments.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Pulls.Reviews.Comments.Reply.ListHeaders, [GitHub.ReviewComment]> {
        try await self.contract.repos.pulls.reviews.comments.list(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            reviewId: self.reviewId,
            GitHubContracts7.Repos.Pulls.Reviews.Comments.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
