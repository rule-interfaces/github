public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Stargazers: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var stargazers: GitHub.Path.Repos.Item.Stargazers { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Stargazers {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.SimpleUser] {
        try await self.contract.repos.stargazers.list(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Stargazers.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func timed(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Stargazer] {
        try await self.contract.repos.stargazers.timed(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Stargazers.Request.TimedQuery(perPage: perPage, page: page)).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Stargazers.Reply.ListHeaders, [GitHub.SimpleUser]> {
        try await self.contract.repos.stargazers.list(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Stargazers.Request.ListQuery(perPage: perPage, page: page))
    }

    public func timedReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Stargazers.Reply.TimedHeaders, [GitHub.Stargazer]> {
        try await self.contract.repos.stargazers.timed(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Stargazers.Request.TimedQuery(perPage: perPage, page: page))
    }
}
