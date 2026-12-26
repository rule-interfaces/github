public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item {
    public struct Key: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let keyId: Int64
    }
}

extension GitHub.Path.Repos.Item {
    public func key(_ keyId: Int64) -> GitHub.Path.Repos.Item.Key { .init(contract: contract, owner: owner, repo: repo, keyId: keyId) }
}

extension GitHub.Path.Repos.Item.Key {
    public func get() async throws(GitHub.Failure) -> GitHub.DeployKey { try await self.contract.repos.keys.get(owner: self.owner, repo: self.repo, keyId: self.keyId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.keys.delete(owner: self.owner, repo: self.repo, keyId: self.keyId) }
}
