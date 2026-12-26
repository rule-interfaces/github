public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Actions.Workflow {
    public struct Timing: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let workflowId: GitHub.WorkflowIdForm
    }
}

extension GitHub.Path.Repos.Item.Actions.Workflow {
    public var timing: GitHub.Path.Repos.Item.Actions.Workflow.Timing { .init(contract: contract, owner: owner, repo: repo, workflowId: workflowId) }
}

extension GitHub.Path.Repos.Item.Actions.Workflow.Timing {
    public func get() async throws(GitHub.Failure) -> GitHub.WorkflowUsage {
        try await self.contract.repos.actions.workflows.timing.get(owner: self.owner, repo: self.repo, workflowId: self.workflowId)
    }
}
