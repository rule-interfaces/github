public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Gist {
    public struct Comment: Sendable {
        package let contract: GitHubContracts.API
        package let gistId: Swift.String
        package let commentId: Int64
    }
}

extension GitHub.Path.Gist {
    public func comment(_ commentId: Int64) -> GitHub.Path.Gist.Comment { .init(contract: contract, gistId: gistId, commentId: commentId) }
}

extension GitHub.Path.Gist.Comment {
    public func get() async throws(GitHub.Failure) -> GitHub.GistComment { try await self.contract.gists.comments.get(gistId: self.gistId, commentId: self.commentId) }

    public func update(body: Swift.String) async throws(GitHub.Failure) -> GitHub.GistComment {
        try await self.contract.gists.comments.update(gistId: self.gistId, commentId: self.commentId, GitHubContracts9.Gists.Comments.Request.Update(body: body))
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.gists.comments.delete(gistId: self.gistId, commentId: self.commentId) }
}
