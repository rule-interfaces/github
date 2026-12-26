public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Actions {
    public struct Runners: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions {
    public var runners: GitHub.Path.Repos.Item.Actions.Runners { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.Runners {
    public func list(name: Swift.String? = nil, perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Runners.Reply.List {
        try await self.contract.repos.actions.runners.list(owner: self.owner, repo: self.repo, GitHubContracts4.Repos.Actions.Runners.Request.ListQuery(name: name, perPage: perPage, page: page)).body
    }

    public func listReply(
        name: Swift.String? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Runners.Reply.ListHeaders, GitHubContracts4.Repos.Actions.Runners.Reply.List> {
        try await self.contract.repos.actions.runners.list(owner: self.owner, repo: self.repo, GitHubContracts4.Repos.Actions.Runners.Request.ListQuery(name: name, perPage: perPage, page: page))
    }
}
