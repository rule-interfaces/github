public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types

extension GitHub.Path.Repos.Item {
    public struct Languages: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var languages: GitHub.Path.Repos.Item.Languages { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Languages {
    public func get() async throws(GitHub.Failure) -> [Swift.String: Int64] { try await self.contract.repos.languages.get(owner: self.owner, repo: self.repo) }
}
