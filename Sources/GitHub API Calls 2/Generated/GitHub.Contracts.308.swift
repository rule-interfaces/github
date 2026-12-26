public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Subscribers: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var subscribers: GitHub.Path.Repos.Item.Subscribers { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Subscribers {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.SimpleUser] {
        try await self.contract.repos.subscribers.list(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Subscribers.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Subscribers.Reply.ListHeaders, [GitHub.SimpleUser]> {
        try await self.contract.repos.subscribers.list(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Subscribers.Request.ListQuery(perPage: perPage, page: page))
    }
}
