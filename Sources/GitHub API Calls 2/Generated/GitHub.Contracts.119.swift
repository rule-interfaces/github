public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Agents.Secrets {
    public struct PublicKey: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Agents.Secrets {
    public var publicKey: GitHub.Path.Repos.Item.Agents.Secrets.PublicKey { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Agents.Secrets.PublicKey {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsPublicKey { try await self.contract.repos.agents.secrets.publicKey.get(owner: self.owner, repo: self.repo) }
}
