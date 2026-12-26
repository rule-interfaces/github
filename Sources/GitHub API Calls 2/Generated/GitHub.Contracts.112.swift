public import Coder
public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path.Repos.Item.Actions.Workflow {
    public struct Runs: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let workflowId: GitHub.WorkflowIdForm
    }
}

extension GitHub.Path.Repos.Item.Actions.Workflow {
    public var runs: GitHub.Path.Repos.Item.Actions.Workflow.Runs { .init(contract: contract, owner: owner, repo: repo, workflowId: workflowId) }
}

extension GitHub.Path.Repos.Item.Actions.Workflow.Runs {
    public func list(
        actor: Swift.String? = nil,
        branch: Swift.String? = nil,
        event: Swift.String? = nil,
        status: GitHubContracts4.Repos.Actions.Workflows.Runs.Request.ListQuery.Status? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        excludePullRequests: Bool? = nil,
        checkSuiteId: Int64? = nil,
        headSha: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Workflows.Runs.Reply.List {
        try await self.contract.repos.actions.workflows.runs.list(
            owner: self.owner,
            repo: self.repo,
            workflowId: self.workflowId,
            GitHubContracts4.Repos.Actions.Workflows.Runs.Request.ListQuery(
                actor: actor,
                branch: branch,
                event: event,
                status: status,
                perPage: perPage,
                page: page,
                created: created,
                excludePullRequests: excludePullRequests,
                checkSuiteId: checkSuiteId,
                headSha: headSha
            )
        ).body
    }

    public func listReply(
        actor: Swift.String? = nil,
        branch: Swift.String? = nil,
        event: Swift.String? = nil,
        status: GitHubContracts4.Repos.Actions.Workflows.Runs.Request.ListQuery.Status? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        excludePullRequests: Bool? = nil,
        checkSuiteId: Int64? = nil,
        headSha: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Workflows.Runs.Reply.ListHeaders, GitHubContracts4.Repos.Actions.Workflows.Runs.Reply.List> {
        try await self.contract.repos.actions.workflows.runs.list(
            owner: self.owner,
            repo: self.repo,
            workflowId: self.workflowId,
            GitHubContracts4.Repos.Actions.Workflows.Runs.Request.ListQuery(
                actor: actor,
                branch: branch,
                event: event,
                status: status,
                perPage: perPage,
                page: page,
                created: created,
                excludePullRequests: excludePullRequests,
                checkSuiteId: checkSuiteId,
                headSha: headSha
            )
        )
    }
}
