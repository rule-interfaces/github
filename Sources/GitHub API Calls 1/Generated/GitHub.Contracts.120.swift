public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Actions.Permissions {
    public struct Workflow: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Permissions {
    public var workflow: GitHub.Path.Orgs.Item.Actions.Permissions.Workflow { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Permissions.Workflow {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsGetDefaultWorkflowPermissions { try await self.contract.orgs.actions.permissions.workflow.get(org: self.org) }

    public func replace(
        defaultWorkflowPermissions: GitHubContracts1.Orgs.Actions.Permissions.Workflow.Request.Replace.DefaultWorkflowPermissions? = nil,
        canApprovePullRequestReviews: Bool? = nil
    ) async throws(GitHub.Failure) {
        try await self.contract.orgs.actions.permissions.workflow.replace(
            org: self.org,
            GitHubContracts1.Orgs.Actions.Permissions.Workflow.Request.Replace(defaultWorkflowPermissions: defaultWorkflowPermissions, canApprovePullRequestReviews: canApprovePullRequestReviews)
        )
    }
}
