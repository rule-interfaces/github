public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types

extension GitHub.Path.Repos.Item.Issues.Comment {
    public struct Pin: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let commentId: Int64
    }
}

extension GitHub.Path.Repos.Item.Issues.Comment {
    public var pin: GitHub.Path.Repos.Item.Issues.Comment.Pin { .init(contract: contract, owner: owner, repo: repo, commentId: commentId) }
}

extension GitHub.Path.Repos.Item.Issues.Comment.Pin {
    public func replace() async throws(GitHub.Failure) -> GitHub.IssueComment {
        try await self.contract.repos.issues.comments.pin.replace(owner: self.owner, repo: self.repo, commentId: self.commentId)
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.issues.comments.pin.delete(owner: self.owner, repo: self.repo, commentId: self.commentId) }
}
