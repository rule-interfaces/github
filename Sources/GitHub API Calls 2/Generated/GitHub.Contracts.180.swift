public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Contributors: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var contributors: GitHub.Path.Repos.Item.Contributors { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Contributors {
    public func list(anon: Swift.String? = nil, perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Contributor]? {
        try await self.contract.repos.contributors.list(owner: self.owner, repo: self.repo, GitHubContracts5.Repos.Contributors.Request.ListQuery(anon: anon, perPage: perPage, page: page)).body
    }

    public func listReply(
        anon: Swift.String? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Contributors.Reply.ListHeaders, [GitHub.Contributor]?> {
        try await self.contract.repos.contributors.list(owner: self.owner, repo: self.repo, GitHubContracts5.Repos.Contributors.Request.ListQuery(anon: anon, perPage: perPage, page: page))
    }
}
