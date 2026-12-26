public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Invitations: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var invitations: GitHub.Path.Repos.Item.Invitations { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Invitations {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.RepositoryInvitation] {
        try await self.contract.repos.invitations.list(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Invitations.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Invitations.Reply.ListHeaders, [GitHub.RepositoryInvitation]> {
        try await self.contract.repos.invitations.list(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Invitations.Request.ListQuery(perPage: perPage, page: page))
    }
}
