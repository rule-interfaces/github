public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Actions.Run.Attempt {
    public struct Logs: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let runId: Int64
        package let attemptNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions.Run.Attempt {
    public var logs: GitHub.Path.Repos.Item.Actions.Run.Attempt.Logs { .init(contract: contract, owner: owner, repo: repo, runId: runId, attemptNumber: attemptNumber) }
}

extension GitHub.Path.Repos.Item.Actions.Run.Attempt.Logs {
    public func get() async throws(GitHub.Failure) {
        _ = try await self.contract.repos.actions.runs.attempts.logs.get(owner: self.owner, repo: self.repo, runId: self.runId, attemptNumber: self.attemptNumber)
    }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Runs.Attempts.Logs.Reply.GetHeaders, HTTP.Reply.Nothing> {
        try await self.contract.repos.actions.runs.attempts.logs.get(owner: self.owner, repo: self.repo, runId: self.runId, attemptNumber: self.attemptNumber)
    }
}
