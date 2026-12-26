public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Actions.Run {
    public struct Artifacts: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let runId: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions.Run {
    public var artifacts: GitHub.Path.Repos.Item.Actions.Run.Artifacts { .init(contract: contract, owner: owner, repo: repo, runId: runId) }
}

extension GitHub.Path.Repos.Item.Actions.Run.Artifacts {
    public func list(
        perPage: Int64? = nil,
        page: Int64? = nil,
        name: Swift.String? = nil,
        direction: GitHubContracts4.Repos.Actions.Runs.Artifacts.Request.ListQuery.Direction? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Runs.Artifacts.Reply.List {
        try await self.contract.repos.actions.runs.artifacts.list(
            owner: self.owner,
            repo: self.repo,
            runId: self.runId,
            GitHubContracts4.Repos.Actions.Runs.Artifacts.Request.ListQuery(perPage: perPage, page: page, name: name, direction: direction)
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil,
        name: Swift.String? = nil,
        direction: GitHubContracts4.Repos.Actions.Runs.Artifacts.Request.ListQuery.Direction? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Runs.Artifacts.Reply.ListHeaders, GitHubContracts4.Repos.Actions.Runs.Artifacts.Reply.List> {
        try await self.contract.repos.actions.runs.artifacts.list(
            owner: self.owner,
            repo: self.repo,
            runId: self.runId,
            GitHubContracts4.Repos.Actions.Runs.Artifacts.Request.ListQuery(perPage: perPage, page: page, name: name, direction: direction)
        )
    }
}
