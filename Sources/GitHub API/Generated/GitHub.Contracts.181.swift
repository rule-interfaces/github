public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.User {
    public struct SshSigningKey: Sendable {
        package let contract: GitHubContracts.API
        package let sshSigningKeyId: Int64
    }
}

extension GitHub.Path.User {
    public func sshSigningKey(_ sshSigningKeyId: Int64) -> GitHub.Path.User.SshSigningKey { .init(contract: contract, sshSigningKeyId: sshSigningKeyId) }
}

extension GitHub.Path.User.SshSigningKey {
    public func get() async throws(GitHub.Failure) -> GitHub.SshSigningKey { try await self.contract.user.sshSigningKeys.get(sshSigningKeyId: self.sshSigningKeyId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.user.sshSigningKeys.delete(sshSigningKeyId: self.sshSigningKeyId) }
}
