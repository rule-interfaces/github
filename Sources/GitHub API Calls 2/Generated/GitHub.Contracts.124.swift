public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types

extension GitHub.Path.Repos.Item {
    public struct Attestations: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var attestations: GitHub.Path.Repos.Item.Attestations { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Attestations {
    public func create(bundle: GitHubContracts4.Repos.Attestations.Request.Create.Bundle) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Attestations.Reply.Create {
        try await self.contract.repos.attestations.create(owner: self.owner, repo: self.repo, GitHubContracts4.Repos.Attestations.Request.Create(bundle: bundle))
    }
}
