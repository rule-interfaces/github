public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Import {
    public struct Authors: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Import {
    public var authors: GitHub.Path.Repos.Item.Import.Authors { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Import.Authors {
    public func list(since: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.PorterAuthor] {
        try await self.contract.repos.`import`.authors.list(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Import.Authors.Request.ListQuery(since: since))
    }
}
