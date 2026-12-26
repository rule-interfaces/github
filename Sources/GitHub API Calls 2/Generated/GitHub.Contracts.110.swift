public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Actions.Workflow {
    public struct Disable: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let workflowId: GitHub.WorkflowIdForm
    }
}

extension GitHub.Path.Repos.Item.Actions.Workflow {
    public var disable: GitHub.Path.Repos.Item.Actions.Workflow.Disable { .init(contract: contract, owner: owner, repo: repo, workflowId: workflowId) }
}

extension GitHub.Path.Repos.Item.Actions.Workflow.Disable {
    public func replace() async throws(GitHub.Failure) { try await self.contract.repos.actions.workflows.disable.replace(owner: self.owner, repo: self.repo, workflowId: self.workflowId) }
}
