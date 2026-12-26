public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Actions.Job {
    public struct Logs: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let jobId: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions.Job {
    public var logs: GitHub.Path.Repos.Item.Actions.Job.Logs { .init(contract: contract, owner: owner, repo: repo, jobId: jobId) }
}

extension GitHub.Path.Repos.Item.Actions.Job.Logs {
    public func get() async throws(GitHub.Failure) -> Swift.String? { try await self.contract.repos.actions.jobs.logs.get(owner: self.owner, repo: self.repo, jobId: self.jobId).body }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Jobs.Logs.Reply.GetHeaders, Swift.String?> {
        try await self.contract.repos.actions.jobs.logs.get(owner: self.owner, repo: self.repo, jobId: self.jobId)
    }
}
