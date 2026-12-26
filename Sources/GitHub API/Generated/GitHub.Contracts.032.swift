public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item {
    public struct Deployment: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let deploymentId: Int64
    }
}

extension GitHub.Path.Repos.Item {
    public func deployment(_ deploymentId: Int64) -> GitHub.Path.Repos.Item.Deployment { .init(contract: contract, owner: owner, repo: repo, deploymentId: deploymentId) }
}

extension GitHub.Path.Repos.Item.Deployment {
    public func get() async throws(GitHub.Failure) -> GitHub.Deployment { try await self.contract.repos.deployments.get(owner: self.owner, repo: self.repo, deploymentId: self.deploymentId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.deployments.delete(owner: self.owner, repo: self.repo, deploymentId: self.deploymentId) }
}
