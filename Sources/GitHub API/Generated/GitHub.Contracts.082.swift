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

extension GitHub.Path.Repos.Item.Pull {
    public struct Comments: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let pullNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Pull {
    public var comments: GitHub.Path.Repos.Item.Pull.Comments { .init(contract: contract, owner: owner, repo: repo, pullNumber: pullNumber) }
}

extension GitHub.Path.Repos.Item.Pull.Comments {
    public func list(
        sort: GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoPullNumberQuery.Sort? = nil,
        direction: GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoPullNumberQuery.Direction? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.PullRequestReviewComment] {
        try await self.contract.repos.pulls.comments.list(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoPullNumberQuery(sort: sort, direction: direction, since: since, perPage: perPage, page: page)
        ).body
    }

    public func create(
        body: Swift.String,
        commitId: Swift.String,
        path: Swift.String,
        position: Int64? = nil,
        side: GitHubContracts7.Repos.Pulls.Comments.Request.Create.Side? = nil,
        line: Int64? = nil,
        startLine: Int64? = nil,
        startSide: GitHubContracts7.Repos.Pulls.Comments.Request.Create.StartSide? = nil,
        inReplyTo: Int64? = nil,
        subjectType: GitHubContracts7.Repos.Pulls.Comments.Request.Create.SubjectType? = nil
    ) async throws(GitHub.Failure) -> GitHub.PullRequestReviewComment {
        try await self.contract.repos.pulls.comments.create(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts7.Repos.Pulls.Comments.Request.Create(
                body: body,
                commitId: commitId,
                path: path,
                position: position,
                side: side,
                line: line,
                startLine: startLine,
                startSide: startSide,
                inReplyTo: inReplyTo,
                subjectType: subjectType
            )
        ).body
    }

    public func listReply(
        sort: GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoPullNumberQuery.Sort? = nil,
        direction: GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoPullNumberQuery.Direction? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Pulls.Comments.Reply.ListOwnerRepoPullNumberHeaders, [GitHub.PullRequestReviewComment]> {
        try await self.contract.repos.pulls.comments.list(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts7.Repos.Pulls.Comments.Request.ListOwnerRepoPullNumberQuery(sort: sort, direction: direction, since: since, perPage: perPage, page: page)
        )
    }

    public func createReply(
        body: Swift.String,
        commitId: Swift.String,
        path: Swift.String,
        position: Int64? = nil,
        side: GitHubContracts7.Repos.Pulls.Comments.Request.Create.Side? = nil,
        line: Int64? = nil,
        startLine: Int64? = nil,
        startSide: GitHubContracts7.Repos.Pulls.Comments.Request.Create.StartSide? = nil,
        inReplyTo: Int64? = nil,
        subjectType: GitHubContracts7.Repos.Pulls.Comments.Request.Create.SubjectType? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Pulls.Comments.Reply.CreateHeaders, GitHub.PullRequestReviewComment> {
        try await self.contract.repos.pulls.comments.create(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts7.Repos.Pulls.Comments.Request.Create(
                body: body,
                commitId: commitId,
                path: path,
                position: position,
                side: side,
                line: line,
                startLine: startLine,
                startSide: startSide,
                inReplyTo: inReplyTo,
                subjectType: subjectType
            )
        )
    }
}
