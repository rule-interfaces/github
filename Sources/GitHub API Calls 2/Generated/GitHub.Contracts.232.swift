public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item {
    public struct Installation: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var installation: GitHub.Path.Repos.Item.Installation { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Installation {
    public func get(clientId: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.Installation {
        try await self.contract.repos.installation.get(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Installation.Request.GetQuery(clientId: clientId))
    }
}
