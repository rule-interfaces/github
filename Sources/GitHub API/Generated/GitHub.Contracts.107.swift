public import Coder
public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path.Repos.Item.Ghsa {
    public struct Comments: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let ghsaId: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Ghsa {
    public var comments: GitHub.Path.Repos.Item.Ghsa.Comments { .init(contract: contract, owner: owner, repo: repo, ghsaId: ghsaId) }
}

extension GitHub.Path.Repos.Item.Ghsa.Comments {
    public func list(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.RepositoryAdvisoryComment] {
        try await self.contract.repos.securityAdvisories.comments.list(
            owner: self.owner,
            repo: self.repo,
            ghsaId: self.ghsaId,
            GitHubContracts7.Repos.SecurityAdvisories.Comments.Request.ListQuery(since: since, perPage: perPage, page: page)
        ).body
    }

    public func create(body: Swift.String) async throws(GitHub.Failure) -> GitHub.RepositoryAdvisoryComment {
        try await self.contract.repos.securityAdvisories.comments.create(
            owner: self.owner,
            repo: self.repo,
            ghsaId: self.ghsaId,
            GitHubContracts7.Repos.SecurityAdvisories.Comments.Request.Create(body: body)
        )
    }

    public func listReply(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.SecurityAdvisories.Comments.Reply.ListHeaders, [GitHub.RepositoryAdvisoryComment]> {
        try await self.contract.repos.securityAdvisories.comments.list(
            owner: self.owner,
            repo: self.repo,
            ghsaId: self.ghsaId,
            GitHubContracts7.Repos.SecurityAdvisories.Comments.Request.ListQuery(since: since, perPage: perPage, page: page)
        )
    }
}
