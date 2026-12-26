public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Labels: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var labels: GitHub.Path.Repos.Item.Labels { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Labels {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Label] {
        try await self.contract.repos.labels.list(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Labels.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func create(name: Swift.String, color: Swift.String? = nil, description: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.Label {
        try await self.contract.repos.labels.create(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Labels.Request.Create(name: name, color: color, description: description)).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Labels.Reply.ListHeaders, [GitHub.Label]> {
        try await self.contract.repos.labels.list(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Labels.Request.ListQuery(perPage: perPage, page: page))
    }

    public func createReply(
        name: Swift.String,
        color: Swift.String? = nil,
        description: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Labels.Reply.CreateHeaders, GitHub.Label> {
        try await self.contract.repos.labels.create(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Labels.Request.Create(name: name, color: color, description: description))
    }
}
