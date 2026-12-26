public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Actions.Run {
    public struct Jobs: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let runId: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions.Run {
    public var jobs: GitHub.Path.Repos.Item.Actions.Run.Jobs { .init(contract: contract, owner: owner, repo: repo, runId: runId) }
}

extension GitHub.Path.Repos.Item.Actions.Run.Jobs {
    public func list(
        filter: GitHubContracts4.Repos.Actions.Runs.Jobs.Request.ListQuery.Filter? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Runs.Jobs.Reply.List {
        try await self.contract.repos.actions.runs.jobs.list(
            owner: self.owner,
            repo: self.repo,
            runId: self.runId,
            GitHubContracts4.Repos.Actions.Runs.Jobs.Request.ListQuery(filter: filter, perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        filter: GitHubContracts4.Repos.Actions.Runs.Jobs.Request.ListQuery.Filter? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Runs.Jobs.Reply.ListHeaders, GitHubContracts4.Repos.Actions.Runs.Jobs.Reply.List> {
        try await self.contract.repos.actions.runs.jobs.list(
            owner: self.owner,
            repo: self.repo,
            runId: self.runId,
            GitHubContracts4.Repos.Actions.Runs.Jobs.Request.ListQuery(filter: filter, perPage: perPage, page: page)
        )
    }
}
