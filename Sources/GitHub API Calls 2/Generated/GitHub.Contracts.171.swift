public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Commits {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let ref: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Commits {
    public func callAsFunction(_ ref: Swift.String) -> GitHub.Path.Repos.Item.Commits.Item { .init(contract: contract, owner: owner, repo: repo, ref: ref) }
}

extension GitHub.Path.Repos.Item.Commits.Item {
    public func get(page: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> GitHub.Commit {
        try await self.contract.repos.commits.get(owner: self.owner, repo: self.repo, ref: self.ref, GitHubContracts5.Repos.Commits.Request.GetQuery(page: page, perPage: perPage))
    }
}
