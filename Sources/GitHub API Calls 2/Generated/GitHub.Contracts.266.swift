public import Coder
public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path.Repos.Item.Pulls {
    public struct Comments: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Pulls {
    public var comments: GitHub.Path.Repos.Item.Pulls.Comments { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Pulls.Comments {
    public func list(
        sort: GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoQuery.Sort? = nil,
        direction: GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoQuery.Direction? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.PullRequestReviewComment] {
        try await self.contract.repos.pulls.comments.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoQuery(sort: sort, direction: direction, since: since, perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        sort: GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoQuery.Sort? = nil,
        direction: GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoQuery.Direction? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Pulls.Comments.Reply.ListOwnerRepoQueryHeaders, [GitHub.PullRequestReviewComment]> {
        try await self.contract.repos.pulls.comments.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoQuery(sort: sort, direction: direction, since: since, perPage: perPage, page: page)
        )
    }
}
