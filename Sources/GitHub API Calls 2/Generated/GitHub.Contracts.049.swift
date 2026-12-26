public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Actions {
    public struct Artifacts: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions {
    public var artifacts: GitHub.Path.Repos.Item.Actions.Artifacts { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.Artifacts {
    public func list(perPage: Int64? = nil, page: Int64? = nil, name: Swift.String? = nil) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Artifacts.Reply.List {
        try await self.contract.repos.actions.artifacts.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Actions.Artifacts.Request.ListQuery(perPage: perPage, page: page, name: name)
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil,
        name: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Artifacts.Reply.ListHeaders, GitHubContracts4.Repos.Actions.Artifacts.Reply.List> {
        try await self.contract.repos.actions.artifacts.list(owner: self.owner, repo: self.repo, GitHubContracts4.Repos.Actions.Artifacts.Request.ListQuery(perPage: perPage, page: page, name: name))
    }
}
