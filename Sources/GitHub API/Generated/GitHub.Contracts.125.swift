public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.User.Codespaces.Secrets {
    public struct PublicKey: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User.Codespaces.Secrets {
    public var publicKey: GitHub.Path.User.Codespaces.Secrets.PublicKey { .init(contract: contract) }
}

extension GitHub.Path.User.Codespaces.Secrets.PublicKey {
    public func get() async throws(GitHub.Failure) -> GitHub.CodespacesUserPublicKey { try await self.contract.user.codespaces.secrets.publicKey.get() }
}
