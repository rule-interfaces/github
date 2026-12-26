public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types

extension GitHub.Path.Repos.Item.Pull.RequestedReviewers {
    public struct Rerequest: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let pullNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Pull.RequestedReviewers {
    public var rerequest: GitHub.Path.Repos.Item.Pull.RequestedReviewers.Rerequest { .init(contract: contract, owner: owner, repo: repo, pullNumber: pullNumber) }
}

extension GitHub.Path.Repos.Item.Pull.RequestedReviewers.Rerequest {
    public func create(reviewers: [Swift.String]? = nil, teamReviewers: [Swift.String]? = nil) async throws(GitHub.Failure) -> GitHub.PullRequestSimple {
        try await self.contract.repos.pulls.requestedReviewers.rerequest.create(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts7.Repos.Pulls.RequestedReviewers.Rerequest.Request.Create(reviewers: reviewers, teamReviewers: teamReviewers)
        )
    }
}
