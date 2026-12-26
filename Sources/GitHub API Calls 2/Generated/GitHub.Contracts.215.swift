public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Git.Ref {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let ref: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Git.Ref {
    public func callAsFunction(_ ref: Swift.String) -> GitHub.Path.Repos.Item.Git.Ref.Item { .init(contract: contract, owner: owner, repo: repo, ref: ref) }
}

extension GitHub.Path.Repos.Item.Git.Ref.Item {
    public func get() async throws(GitHub.Failure) -> GitHub.GitRef { try await self.contract.repos.git.ref.get(owner: self.owner, repo: self.repo, ref: self.ref) }
}
