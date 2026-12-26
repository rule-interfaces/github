public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Actions.Permissions {
    public struct ForkPrContributorApproval: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Permissions {
    public var forkPrContributorApproval: GitHub.Path.Orgs.Item.Actions.Permissions.ForkPrContributorApproval { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Permissions.ForkPrContributorApproval {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsForkPrContributorApproval { try await self.contract.orgs.actions.permissions.forkPrContributorApproval.get(org: self.org) }

    public func replace(approvalPolicy: GitHubContracts1.Orgs.Actions.Permissions.ForkPrContributorApproval.Request.Replace.ApprovalPolicy) async throws(GitHub.Failure) {
        try await self.contract.orgs.actions.permissions.forkPrContributorApproval.replace(
            org: self.org,
            GitHubContracts1.Orgs.Actions.Permissions.ForkPrContributorApproval.Request.Replace(approvalPolicy: approvalPolicy)
        )
    }
}
