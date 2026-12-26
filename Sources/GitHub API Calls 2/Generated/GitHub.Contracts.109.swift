public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension GitHub.Path.Repos.Item.Actions {
    public struct Workflow: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let workflowId: GitHub.WorkflowIdForm
    }
}

extension GitHub.Path.Repos.Item.Actions {
    public func workflow(_ workflowId: GitHub.WorkflowIdForm) -> GitHub.Path.Repos.Item.Actions.Workflow { .init(contract: contract, owner: owner, repo: repo, workflowId: workflowId) }
}

extension GitHub.Path.Repos.Item.Actions.Workflow {
    public func get() async throws(GitHub.Failure) -> GitHub.Workflow { try await self.contract.repos.actions.workflows.get(owner: self.owner, repo: self.repo, workflowId: self.workflowId) }

    public func dispatches(ref: Swift.String, inputs: JSON? = nil, returnRunDetails: Bool? = nil) async throws(GitHub.Failure) -> GitHub.WorkflowDispatchResponse? {
        try await self.contract.repos.actions.workflows.dispatches(
            owner: self.owner,
            repo: self.repo,
            workflowId: self.workflowId,
            GitHubContracts4.Repos.Actions.Workflows.Request.Dispatches(ref: ref, inputs: inputs, returnRunDetails: returnRunDetails)
        ).body
    }

    public func dispatchesReply(
        ref: Swift.String,
        inputs: JSON? = nil,
        returnRunDetails: Bool? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.WorkflowDispatchResponse?> {
        try await self.contract.repos.actions.workflows.dispatches(
            owner: self.owner,
            repo: self.repo,
            workflowId: self.workflowId,
            GitHubContracts4.Repos.Actions.Workflows.Request.Dispatches(ref: ref, inputs: inputs, returnRunDetails: returnRunDetails)
        )
    }
}
