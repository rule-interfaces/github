public import Coder
public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path.Repos.Item.Issue {
    public struct Comments: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue {
    public var comments: GitHub.Path.Repos.Item.Issue.Comments { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber) }
}

extension GitHub.Path.Repos.Item.Issue.Comments {
    public func list(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.IssueComment] {
        try await self.contract.repos.issues.comments.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Comments.Request.ListOwnerRepoIssueNumberQuery(since: since, perPage: perPage, page: page)
        ).body
    }

    public func create(body: Swift.String) async throws(GitHub.Failure) -> GitHub.IssueComment {
        try await self.contract.repos.issues.comments.create(owner: self.owner, repo: self.repo, issueNumber: self.issueNumber, GitHubContracts6.Repos.Issues.Comments.Request.Create(body: body)).body
    }

    public func listReply(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Comments.Reply.ListOwnerRepoIssueNumberHeaders, [GitHub.IssueComment]> {
        try await self.contract.repos.issues.comments.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Comments.Request.ListOwnerRepoIssueNumberQuery(since: since, perPage: perPage, page: page)
        )
    }

    public func createReply(body: Swift.String) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Comments.Reply.CreateHeaders, GitHub.IssueComment> {
        try await self.contract.repos.issues.comments.create(owner: self.owner, repo: self.repo, issueNumber: self.issueNumber, GitHubContracts6.Repos.Issues.Comments.Request.Create(body: body))
    }
}
