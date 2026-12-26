public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Pull.Review {
    public struct Dismissals: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let pullNumber: Int64
        package let reviewId: Int64
    }
}

extension GitHub.Path.Repos.Item.Pull.Review {
    public var dismissals: GitHub.Path.Repos.Item.Pull.Review.Dismissals { .init(contract: contract, owner: owner, repo: repo, pullNumber: pullNumber, reviewId: reviewId) }
}

extension GitHub.Path.Repos.Item.Pull.Review.Dismissals {
    public func replace(message: Swift.String, event: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.PullRequestReview {
        try await self.contract.repos.pulls.reviews.dismissals.replace(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            reviewId: self.reviewId,
            GitHubContracts7.Repos.Pulls.Reviews.Dismissals.Request.Replace(message: message, event: event)
        )
    }
}
