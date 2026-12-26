public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Actions.Run.Attempt {
    public struct Jobs: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let runId: Int64
        package let attemptNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions.Run.Attempt {
    public var jobs: GitHub.Path.Repos.Item.Actions.Run.Attempt.Jobs { .init(contract: contract, owner: owner, repo: repo, runId: runId, attemptNumber: attemptNumber) }
}

extension GitHub.Path.Repos.Item.Actions.Run.Attempt.Jobs {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Runs.Attempts.Jobs.Reply.List {
        try await self.contract.repos.actions.runs.attempts.jobs.list(
            owner: self.owner,
            repo: self.repo,
            runId: self.runId,
            attemptNumber: self.attemptNumber,
            GitHubContracts4.Repos.Actions.Runs.Attempts.Jobs.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Runs.Attempts.Jobs.Reply.ListHeaders, GitHubContracts4.Repos.Actions.Runs.Attempts.Jobs.Reply.List> {
        try await self.contract.repos.actions.runs.attempts.jobs.list(
            owner: self.owner,
            repo: self.repo,
            runId: self.runId,
            attemptNumber: self.attemptNumber,
            GitHubContracts4.Repos.Actions.Runs.Attempts.Jobs.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
