public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Actions.Job.Step {
    public struct Logs: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let jobId: Int64
        package let stepNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions.Job.Step {
    public var logs: GitHub.Path.Repos.Item.Actions.Job.Step.Logs { .init(contract: contract, owner: owner, repo: repo, jobId: jobId, stepNumber: stepNumber) }
}

extension GitHub.Path.Repos.Item.Actions.Job.Step.Logs {
    public func get() async throws(GitHub.Failure) {
        _ = try await self.contract.repos.actions.jobs.steps.logs.get(owner: self.owner, repo: self.repo, jobId: self.jobId, stepNumber: self.stepNumber)
    }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Jobs.Steps.Logs.Reply.GetHeaders, HTTP.Reply.Nothing> {
        try await self.contract.repos.actions.jobs.steps.logs.get(owner: self.owner, repo: self.repo, jobId: self.jobId, stepNumber: self.stepNumber)
    }
}
