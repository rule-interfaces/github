public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.User {
    public struct GpgKey: Sendable {
        package let contract: GitHubContracts.API
        package let gpgKeyId: Int64
    }
}

extension GitHub.Path.User {
    public func gpgKey(_ gpgKeyId: Int64) -> GitHub.Path.User.GpgKey { .init(contract: contract, gpgKeyId: gpgKeyId) }
}

extension GitHub.Path.User.GpgKey {
    public func get() async throws(GitHub.Failure) -> GitHub.GpgKey { try await self.contract.user.gpgKeys.get(gpgKeyId: self.gpgKeyId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.user.gpgKeys.delete(gpgKeyId: self.gpgKeyId) }
}
