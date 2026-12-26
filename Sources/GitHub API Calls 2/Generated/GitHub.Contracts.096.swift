public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types

extension GitHub.Path.Repos.Item.Actions {
    public struct Run: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let runId: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions {
    public func run(_ runId: Int64) -> GitHub.Path.Repos.Item.Actions.Run { .init(contract: contract, owner: owner, repo: repo, runId: runId) }
}

extension GitHub.Path.Repos.Item.Actions.Run {
    public func get(excludePullRequests: Bool? = nil) async throws(GitHub.Failure) -> GitHub.WorkflowRun {
        try await self.contract.repos.actions.runs.get(
            owner: self.owner,
            repo: self.repo,
            runId: self.runId,
            GitHubContracts4.Repos.Actions.Runs.Request.GetQuery(excludePullRequests: excludePullRequests)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.actions.runs.delete(owner: self.owner, repo: self.repo, runId: self.runId) }

    public func approve() async throws(GitHub.Failure) { try await self.contract.repos.actions.runs.approve(owner: self.owner, repo: self.repo, runId: self.runId) }

    public func cancel() async throws(GitHub.Failure) { try await self.contract.repos.actions.runs.cancel(owner: self.owner, repo: self.repo, runId: self.runId) }

    public func deploymentProtectionRule(_ request: GitHubContracts4.Repos.Actions.Runs.Request.DeploymentProtectionRuleBody) async throws(GitHub.Failure) {
        try await self.contract.repos.actions.runs.deploymentProtectionRule(owner: self.owner, repo: self.repo, runId: self.runId, request)
    }

    public func forceCancel() async throws(GitHub.Failure) { try await self.contract.repos.actions.runs.forceCancel(owner: self.owner, repo: self.repo, runId: self.runId) }

    public func rerun(enableDebugLogging: Bool? = nil) async throws(GitHub.Failure) {
        try await self.contract.repos.actions.runs.rerun(
            owner: self.owner,
            repo: self.repo,
            runId: self.runId,
            GitHubContracts4.Repos.Actions.Runs.Request.Rerun(enableDebugLogging: enableDebugLogging)
        )
    }

    public func rerunFailedJobs(enableDebugLogging: Bool? = nil) async throws(GitHub.Failure) {
        try await self.contract.repos.actions.runs.rerunFailedJobs(
            owner: self.owner,
            repo: self.repo,
            runId: self.runId,
            GitHubContracts4.Repos.Actions.Runs.Request.RerunFailedJobs(enableDebugLogging: enableDebugLogging)
        )
    }
}
