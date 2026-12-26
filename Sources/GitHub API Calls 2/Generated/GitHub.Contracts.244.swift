public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Issues.Comment {
    public struct Reactions: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let commentId: Int64
    }
}

extension GitHub.Path.Repos.Item.Issues.Comment {
    public var reactions: GitHub.Path.Repos.Item.Issues.Comment.Reactions { .init(contract: contract, owner: owner, repo: repo, commentId: commentId) }
}

extension GitHub.Path.Repos.Item.Issues.Comment.Reactions {
    public func list(
        content: GitHubContracts6.Repos.Issues.Comments.Reactions.Request.ListQuery.Content? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Reaction] {
        try await self.contract.repos.issues.comments.reactions.list(
            owner: self.owner,
            repo: self.repo,
            commentId: self.commentId,
            GitHubContracts6.Repos.Issues.Comments.Reactions.Request.ListQuery(content: content, perPage: perPage, page: page)
        ).body
    }

    public func create(content: GitHubContracts6.Repos.Issues.Comments.Reactions.Request.Create.Content) async throws(GitHub.Failure) -> GitHub.Reaction {
        try await self.contract.repos.issues.comments.reactions.create(
            owner: self.owner,
            repo: self.repo,
            commentId: self.commentId,
            GitHubContracts6.Repos.Issues.Comments.Reactions.Request.Create(content: content)
        ).body
    }

    public func listReply(
        content: GitHubContracts6.Repos.Issues.Comments.Reactions.Request.ListQuery.Content? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Comments.Reactions.Reply.ListHeaders, [GitHub.Reaction]> {
        try await self.contract.repos.issues.comments.reactions.list(
            owner: self.owner,
            repo: self.repo,
            commentId: self.commentId,
            GitHubContracts6.Repos.Issues.Comments.Reactions.Request.ListQuery(content: content, perPage: perPage, page: page)
        )
    }

    public func createReply(content: GitHubContracts6.Repos.Issues.Comments.Reactions.Request.Create.Content) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.Reaction> {
        try await self.contract.repos.issues.comments.reactions.create(
            owner: self.owner,
            repo: self.repo,
            commentId: self.commentId,
            GitHubContracts6.Repos.Issues.Comments.Reactions.Request.Create(content: content)
        )
    }
}
