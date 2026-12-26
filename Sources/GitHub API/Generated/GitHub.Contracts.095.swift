public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Pull {
    public struct Review: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let pullNumber: Int64
        package let reviewId: Int64
    }
}

extension GitHub.Path.Repos.Item.Pull {
    public func review(_ reviewId: Int64) -> GitHub.Path.Repos.Item.Pull.Review { .init(contract: contract, owner: owner, repo: repo, pullNumber: pullNumber, reviewId: reviewId) }
}

extension GitHub.Path.Repos.Item.Pull.Review {
    public func get() async throws(GitHub.Failure) -> GitHub.PullRequestReview {
        try await self.contract.repos.pulls.reviews.get(owner: self.owner, repo: self.repo, pullNumber: self.pullNumber, reviewId: self.reviewId)
    }

    public func replace(body: Swift.String) async throws(GitHub.Failure) -> GitHub.PullRequestReview {
        try await self.contract.repos.pulls.reviews.replace(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            reviewId: self.reviewId,
            GitHubContracts7.Repos.Pulls.Reviews.Request.Replace(body: body)
        )
    }

    public func delete() async throws(GitHub.Failure) -> GitHub.PullRequestReview {
        try await self.contract.repos.pulls.reviews.delete(owner: self.owner, repo: self.repo, pullNumber: self.pullNumber, reviewId: self.reviewId)
    }

    public func events(event: GitHubContracts7.Repos.Pulls.Reviews.Request.Events.Event, body: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.PullRequestReview {
        try await self.contract.repos.pulls.reviews.events(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            reviewId: self.reviewId,
            GitHubContracts7.Repos.Pulls.Reviews.Request.Events(event: event, body: body)
        )
    }
}
