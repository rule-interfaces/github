public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.User.Codespaces.Secret {
    public struct Repository: Sendable {
        package let contract: GitHubContracts.API
        package let secretName: Swift.String
        package let repositoryId: Int64
    }
}

extension GitHub.Path.User.Codespaces.Secret {
    public func repository(_ repositoryId: Int64) -> GitHub.Path.User.Codespaces.Secret.Repository { .init(contract: contract, secretName: secretName, repositoryId: repositoryId) }
}

extension GitHub.Path.User.Codespaces.Secret.Repository {
    public func replace() async throws(GitHub.Failure) { try await self.contract.user.codespaces.secrets.repositories.replace(secretName: self.secretName, repositoryId: self.repositoryId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.user.codespaces.secrets.repositories.delete(secretName: self.secretName, repositoryId: self.repositoryId) }
}
