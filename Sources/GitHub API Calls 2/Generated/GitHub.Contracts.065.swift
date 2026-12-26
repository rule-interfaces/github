public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Actions.Permissions {
    public struct ForkPrContributorApproval: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions.Permissions {
    public var forkPrContributorApproval: GitHub.Path.Repos.Item.Actions.Permissions.ForkPrContributorApproval { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.Permissions.ForkPrContributorApproval {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsForkPrContributorApproval {
        try await self.contract.repos.actions.permissions.forkPrContributorApproval.get(owner: self.owner, repo: self.repo)
    }

    public func replace(approvalPolicy: GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval.Request.Replace.ApprovalPolicy) async throws(GitHub.Failure) {
        try await self.contract.repos.actions.permissions.forkPrContributorApproval.replace(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval.Request.Replace(approvalPolicy: approvalPolicy)
        )
    }
}
