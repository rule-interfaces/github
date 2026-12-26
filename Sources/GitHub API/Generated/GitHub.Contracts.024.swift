public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Comment {
    public struct Reactions: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let commentId: Int64
    }
}

extension GitHub.Path.Repos.Item.Comment {
    public var reactions: GitHub.Path.Repos.Item.Comment.Reactions { .init(contract: contract, owner: owner, repo: repo, commentId: commentId) }
}

extension GitHub.Path.Repos.Item.Comment.Reactions {
    public func list(content: GitHubContracts5.Repos.Comments.Reactions.Request.ListQuery.Content? = nil, perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Reaction] {
        try await self.contract.repos.comments.reactions.list(
            owner: self.owner,
            repo: self.repo,
            commentId: self.commentId,
            GitHubContracts5.Repos.Comments.Reactions.Request.ListQuery(content: content, perPage: perPage, page: page)
        ).body
    }

    public func create(content: GitHubContracts5.Repos.Comments.Reactions.Request.Create.Content) async throws(GitHub.Failure) -> GitHub.Reaction {
        try await self.contract.repos.comments.reactions.create(
            owner: self.owner,
            repo: self.repo,
            commentId: self.commentId,
            GitHubContracts5.Repos.Comments.Reactions.Request.Create(content: content)
        ).body
    }

    public func listReply(
        content: GitHubContracts5.Repos.Comments.Reactions.Request.ListQuery.Content? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Comments.Reactions.Reply.ListHeaders, [GitHub.Reaction]> {
        try await self.contract.repos.comments.reactions.list(
            owner: self.owner,
            repo: self.repo,
            commentId: self.commentId,
            GitHubContracts5.Repos.Comments.Reactions.Request.ListQuery(content: content, perPage: perPage, page: page)
        )
    }

    public func createReply(content: GitHubContracts5.Repos.Comments.Reactions.Request.Create.Content) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.Reaction> {
        try await self.contract.repos.comments.reactions.create(
            owner: self.owner,
            repo: self.repo,
            commentId: self.commentId,
            GitHubContracts5.Repos.Comments.Reactions.Request.Create(content: content)
        )
    }
}
