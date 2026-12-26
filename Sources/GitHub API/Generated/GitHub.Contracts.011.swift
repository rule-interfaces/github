public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types

extension GitHub.Path.Repos.Item.Branch.Protection {
    public struct RequiredPullRequestReviews: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let branch: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Branch.Protection {
    public var requiredPullRequestReviews: GitHub.Path.Repos.Item.Branch.Protection.RequiredPullRequestReviews { .init(contract: contract, owner: owner, repo: repo, branch: branch) }
}

extension GitHub.Path.Repos.Item.Branch.Protection.RequiredPullRequestReviews {
    public func get() async throws(GitHub.Failure) -> GitHub.ProtectedBranchPullRequestReview {
        try await self.contract.repos.branches.protection.requiredPullRequestReviews.get(owner: self.owner, repo: self.repo, branch: self.branch)
    }

    public func update(
        dismissalRestrictions: GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Request.Update.DismissalRestrictions? = nil,
        dismissStaleReviews: Bool? = nil,
        requireCodeOwnerReviews: Bool? = nil,
        requiredApprovingReviewCount: Int64? = nil,
        requireLastPushApproval: Bool? = nil,
        bypassPullRequestAllowances: GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Request.Update.BypassPullRequestAllowances? = nil
    ) async throws(GitHub.Failure) -> GitHub.ProtectedBranchPullRequestReview {
        try await self.contract.repos.branches.protection.requiredPullRequestReviews.update(
            owner: self.owner,
            repo: self.repo,
            branch: self.branch,
            GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Request.Update(
                dismissalRestrictions: dismissalRestrictions,
                dismissStaleReviews: dismissStaleReviews,
                requireCodeOwnerReviews: requireCodeOwnerReviews,
                requiredApprovingReviewCount: requiredApprovingReviewCount,
                requireLastPushApproval: requireLastPushApproval,
                bypassPullRequestAllowances: bypassPullRequestAllowances
            )
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.branches.protection.requiredPullRequestReviews.delete(owner: self.owner, repo: self.repo, branch: self.branch) }
}
