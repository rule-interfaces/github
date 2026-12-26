public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.User.Installation {
    public struct Repository: Sendable {
        package let contract: GitHubContracts.API
        package let installationId: Int64
        package let repositoryId: Int64
    }
}

extension GitHub.Path.User.Installation {
    public func repository(_ repositoryId: Int64) -> GitHub.Path.User.Installation.Repository { .init(contract: contract, installationId: installationId, repositoryId: repositoryId) }
}

extension GitHub.Path.User.Installation.Repository {
    public func replace() async throws(GitHub.Failure) { try await self.contract.user.installations.repositories.replace(installationId: self.installationId, repositoryId: self.repositoryId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.user.installations.repositories.delete(installationId: self.installationId, repositoryId: self.repositoryId) }
}
