public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Import {
    public struct Author: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let authorId: Int64
    }
}

extension GitHub.Path.Repos.Item.Import {
    public func author(_ authorId: Int64) -> GitHub.Path.Repos.Item.Import.Author { .init(contract: contract, owner: owner, repo: repo, authorId: authorId) }
}

extension GitHub.Path.Repos.Item.Import.Author {
    public func update(email: Swift.String? = nil, name: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.PorterAuthor {
        try await self.contract.repos.`import`.authors.update(
            owner: self.owner,
            repo: self.repo,
            authorId: self.authorId,
            GitHubContracts6.Repos.Import.Authors.Request.Update(email: email, name: name)
        )
    }
}
