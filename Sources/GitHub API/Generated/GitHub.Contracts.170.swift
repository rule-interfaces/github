public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.User {
    public struct Key: Sendable {
        package let contract: GitHubContracts.API
        package let keyId: Int64
    }
}

extension GitHub.Path.User {
    public func key(_ keyId: Int64) -> GitHub.Path.User.Key { .init(contract: contract, keyId: keyId) }
}

extension GitHub.Path.User.Key {
    public func get() async throws(GitHub.Failure) -> GitHub.Key { try await self.contract.user.keys.get(keyId: self.keyId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.user.keys.delete(keyId: self.keyId) }
}
