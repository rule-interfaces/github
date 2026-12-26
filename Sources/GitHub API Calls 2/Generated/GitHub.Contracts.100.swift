public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Actions.Run {
    public struct ConcurrencyGroups: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let runId: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions.Run {
    public var concurrencyGroups: GitHub.Path.Repos.Item.Actions.Run.ConcurrencyGroups { .init(contract: contract, owner: owner, repo: repo, runId: runId) }
}

extension GitHub.Path.Repos.Item.Actions.Run.ConcurrencyGroups {
    public func list(perPage: Int64? = nil, before: Swift.String? = nil, after: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.ConcurrencyGroupRunList {
        try await self.contract.repos.actions.runs.concurrencyGroups.list(
            owner: self.owner,
            repo: self.repo,
            runId: self.runId,
            GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups.Request.ListQuery(perPage: perPage, before: before, after: after)
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups.Reply.ListHeaders, GitHub.ConcurrencyGroupRunList> {
        try await self.contract.repos.actions.runs.concurrencyGroups.list(
            owner: self.owner,
            repo: self.repo,
            runId: self.runId,
            GitHubContracts4.Repos.Actions.Runs.ConcurrencyGroups.Request.ListQuery(perPage: perPage, before: before, after: after)
        )
    }
}
