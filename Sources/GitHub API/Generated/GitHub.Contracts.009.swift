public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types

extension GitHub.Path.Repos.Item.Branch {
    public struct Protection: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let branch: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Branch {
    public var protection: GitHub.Path.Repos.Item.Branch.Protection { .init(contract: contract, owner: owner, repo: repo, branch: branch) }
}

extension GitHub.Path.Repos.Item.Branch.Protection {
    public func get() async throws(GitHub.Failure) -> GitHub.BranchProtection { try await self.contract.repos.branches.protection.get(owner: self.owner, repo: self.repo, branch: self.branch) }

    public func replace(
        requiredStatusChecks: GitHubContracts4.Repos.Branches.Protection.Request.Replace.RequiredStatusChecks? = nil,
        enforceAdmins: Bool? = nil,
        requiredPullRequestReviews: GitHubContracts4.Repos.Branches.Protection.Request.Replace.RequiredPullRequestReviews? = nil,
        restrictions: GitHubContracts4.Repos.Branches.Protection.Request.Replace.Restrictions? = nil,
        requiredLinearHistory: Bool? = nil,
        allowForcePushes: Bool? = nil,
        allowDeletions: Bool? = nil,
        blockCreations: Bool? = nil,
        requiredConversationResolution: Bool? = nil,
        lockBranch: Bool? = nil,
        allowForkSyncing: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.ProtectedBranch {
        try await self.contract.repos.branches.protection.replace(
            owner: self.owner,
            repo: self.repo,
            branch: self.branch,
            GitHubContracts4.Repos.Branches.Protection.Request.Replace(
                requiredStatusChecks: requiredStatusChecks,
                enforceAdmins: enforceAdmins,
                requiredPullRequestReviews: requiredPullRequestReviews,
                restrictions: restrictions,
                requiredLinearHistory: requiredLinearHistory,
                allowForcePushes: allowForcePushes,
                allowDeletions: allowDeletions,
                blockCreations: blockCreations,
                requiredConversationResolution: requiredConversationResolution,
                lockBranch: lockBranch,
                allowForkSyncing: allowForkSyncing
            )
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.branches.protection.delete(owner: self.owner, repo: self.repo, branch: self.branch) }
}
