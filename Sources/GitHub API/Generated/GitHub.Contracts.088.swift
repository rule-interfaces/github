public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Pull {
    public struct RequestedReviewers: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let pullNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Pull {
    public var requestedReviewers: GitHub.Path.Repos.Item.Pull.RequestedReviewers { .init(contract: contract, owner: owner, repo: repo, pullNumber: pullNumber) }
}

extension GitHub.Path.Repos.Item.Pull.RequestedReviewers {
    public func get() async throws(GitHub.Failure) -> GitHub.PullRequestReviewRequest {
        try await self.contract.repos.pulls.requestedReviewers.get(owner: self.owner, repo: self.repo, pullNumber: self.pullNumber).body
    }

    public func create(reviewers: [Swift.String]? = nil, teamReviewers: [Swift.String]? = nil) async throws(GitHub.Failure) -> GitHub.PullRequestSimple {
        try await self.contract.repos.pulls.requestedReviewers.create(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts7.Repos.Pulls.RequestedReviewers.Request.Create(reviewers: reviewers, teamReviewers: teamReviewers)
        )
    }

    public func delete(reviewers: [Swift.String], teamReviewers: [Swift.String]? = nil) async throws(GitHub.Failure) -> GitHub.PullRequestSimple {
        try await self.contract.repos.pulls.requestedReviewers.delete(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts7.Repos.Pulls.RequestedReviewers.Request.Delete(reviewers: reviewers, teamReviewers: teamReviewers)
        )
    }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Pulls.RequestedReviewers.Reply.GetHeaders, GitHub.PullRequestReviewRequest> {
        try await self.contract.repos.pulls.requestedReviewers.get(owner: self.owner, repo: self.repo, pullNumber: self.pullNumber)
    }
}
