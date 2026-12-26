public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types

extension GitHub.Path.Repos.Item.Actions.Run {
    public struct Attempt: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let runId: Int64
        package let attemptNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions.Run {
    public func attempt(_ attemptNumber: Int64) -> GitHub.Path.Repos.Item.Actions.Run.Attempt { .init(contract: contract, owner: owner, repo: repo, runId: runId, attemptNumber: attemptNumber) }
}

extension GitHub.Path.Repos.Item.Actions.Run.Attempt {
    public func get(excludePullRequests: Bool? = nil) async throws(GitHub.Failure) -> GitHub.WorkflowRun {
        try await self.contract.repos.actions.runs.attempts.get(
            owner: self.owner,
            repo: self.repo,
            runId: self.runId,
            attemptNumber: self.attemptNumber,
            GitHubContracts4.Repos.Actions.Runs.Attempts.Request.GetQuery(excludePullRequests: excludePullRequests)
        )
    }
}
