public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path {
    public struct Repository: Sendable {
        package let contract: GitHubContracts.API
        package let repositoryId: Int64
    }
}

extension GitHub.Path {
    public func repository(_ repositoryId: Int64) -> GitHub.Path.Repository { .init(contract: contract, repositoryId: repositoryId) }
}

extension GitHub.Path.Repository {
    public func get() async throws(GitHub.Failure) -> GitHub.FullRepository { try await self.contract.repositories.get(repositoryId: self.repositoryId) }
}
