public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Environment.Secrets {
    public struct PublicKey: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let environmentName: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Environment.Secrets {
    public var publicKey: GitHub.Path.Repos.Item.Environment.Secrets.PublicKey { .init(contract: contract, owner: owner, repo: repo, environmentName: environmentName) }
}

extension GitHub.Path.Repos.Item.Environment.Secrets.PublicKey {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsPublicKey {
        try await self.contract.repos.environments.secrets.publicKey.get(owner: self.owner, repo: self.repo, environmentName: self.environmentName)
    }
}
