public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Ghsa {
    public struct Comment: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let ghsaId: Swift.String
        package let commentId: Int64
    }
}

extension GitHub.Path.Repos.Item.Ghsa {
    public func comment(_ commentId: Int64) -> GitHub.Path.Repos.Item.Ghsa.Comment { .init(contract: contract, owner: owner, repo: repo, ghsaId: ghsaId, commentId: commentId) }
}

extension GitHub.Path.Repos.Item.Ghsa.Comment {
    public func get() async throws(GitHub.Failure) -> GitHub.RepositoryAdvisoryComment {
        try await self.contract.repos.securityAdvisories.comments.get(owner: self.owner, repo: self.repo, ghsaId: self.ghsaId, commentId: self.commentId)
    }

    public func update(body: Swift.String) async throws(GitHub.Failure) -> GitHub.RepositoryAdvisoryComment {
        try await self.contract.repos.securityAdvisories.comments.update(
            owner: self.owner,
            repo: self.repo,
            ghsaId: self.ghsaId,
            commentId: self.commentId,
            GitHubContracts7.Repos.SecurityAdvisories.Comments.Request.Update(body: body)
        )
    }
}
