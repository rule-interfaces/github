public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Actions.Run {
    public struct Logs: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let runId: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions.Run {
    public var logs: GitHub.Path.Repos.Item.Actions.Run.Logs { .init(contract: contract, owner: owner, repo: repo, runId: runId) }
}

extension GitHub.Path.Repos.Item.Actions.Run.Logs {
    public func get() async throws(GitHub.Failure) { _ = try await self.contract.repos.actions.runs.logs.get(owner: self.owner, repo: self.repo, runId: self.runId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.actions.runs.logs.delete(owner: self.owner, repo: self.repo, runId: self.runId) }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Runs.Logs.Reply.GetHeaders, HTTP.Reply.Nothing> {
        try await self.contract.repos.actions.runs.logs.get(owner: self.owner, repo: self.repo, runId: self.runId)
    }
}
