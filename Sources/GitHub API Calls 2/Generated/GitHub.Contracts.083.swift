public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Actions {
    public struct Artifact: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let artifactId: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions {
    public func artifact(_ artifactId: Int64) -> GitHub.Path.Repos.Item.Actions.Artifact { .init(contract: contract, owner: owner, repo: repo, artifactId: artifactId) }
}

extension GitHub.Path.Repos.Item.Actions.Artifact {
    public func get() async throws(GitHub.Failure) -> GitHub.Artifact { try await self.contract.repos.actions.artifacts.get(owner: self.owner, repo: self.repo, artifactId: self.artifactId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.actions.artifacts.delete(owner: self.owner, repo: self.repo, artifactId: self.artifactId) }
}
