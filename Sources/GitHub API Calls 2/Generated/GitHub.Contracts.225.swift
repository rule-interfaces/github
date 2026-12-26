public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Hooks: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var hooks: GitHub.Path.Repos.Item.Hooks { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Hooks {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Hook] {
        try await self.contract.repos.hooks.list(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Hooks.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func create(
        name: Swift.String? = nil,
        config: GitHubContracts6.Repos.Hooks.Request.Create.Config? = nil,
        events: [Swift.String]? = nil,
        active: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.Hook {
        try await self.contract.repos.hooks.create(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Hooks.Request.Create(name: name, config: config, events: events, active: active)).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Hooks.Reply.ListHeaders, [GitHub.Hook]> {
        try await self.contract.repos.hooks.list(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Hooks.Request.ListQuery(perPage: perPage, page: page))
    }

    public func createReply(
        name: Swift.String? = nil,
        config: GitHubContracts6.Repos.Hooks.Request.Create.Config? = nil,
        events: [Swift.String]? = nil,
        active: Bool? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Hooks.Reply.CreateHeaders, GitHub.Hook> {
        try await self.contract.repos.hooks.create(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Hooks.Request.Create(name: name, config: config, events: events, active: active))
    }
}
