public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Actions.Permissions {
    public struct Workflow: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions.Permissions {
    public var workflow: GitHub.Path.Repos.Item.Actions.Permissions.Workflow { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.Permissions.Workflow {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsGetDefaultWorkflowPermissions {
        try await self.contract.repos.actions.permissions.workflow.get(owner: self.owner, repo: self.repo)
    }

    public func replace(
        defaultWorkflowPermissions: GitHubContracts4.Repos.Actions.Permissions.Workflow.Request.Replace.DefaultWorkflowPermissions? = nil,
        canApprovePullRequestReviews: Bool? = nil
    ) async throws(GitHub.Failure) {
        try await self.contract.repos.actions.permissions.workflow.replace(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Actions.Permissions.Workflow.Request.Replace(defaultWorkflowPermissions: defaultWorkflowPermissions, canApprovePullRequestReviews: canApprovePullRequestReviews)
        )
    }
}
