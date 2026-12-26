public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Keys: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var keys: GitHub.Path.Repos.Item.Keys { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Keys {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.DeployKey] {
        try await self.contract.repos.keys.list(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Keys.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func create(key: Swift.String, title: Swift.String? = nil, readOnly: Bool? = nil) async throws(GitHub.Failure) -> GitHub.DeployKey {
        try await self.contract.repos.keys.create(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Keys.Request.Create(key: key, title: title, readOnly: readOnly)).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Keys.Reply.ListHeaders, [GitHub.DeployKey]> {
        try await self.contract.repos.keys.list(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Keys.Request.ListQuery(perPage: perPage, page: page))
    }

    public func createReply(
        key: Swift.String,
        title: Swift.String? = nil,
        readOnly: Bool? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Keys.Reply.CreateHeaders, GitHub.DeployKey> {
        try await self.contract.repos.keys.create(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Keys.Request.Create(key: key, title: title, readOnly: readOnly))
    }
}
