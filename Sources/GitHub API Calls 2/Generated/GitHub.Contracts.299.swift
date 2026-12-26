public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Stargazers {
    public struct History: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Stargazers {
    public var history: GitHub.Path.Repos.Item.Stargazers.History { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Stargazers.History {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.StargazerHistory] {
        try await self.contract.repos.stargazers.history.list(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Stargazers.History.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Stargazers.History.Reply.ListHeaders, [GitHub.StargazerHistory]> {
        try await self.contract.repos.stargazers.history.list(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Stargazers.History.Request.ListQuery(perPage: perPage, page: page))
    }
}
