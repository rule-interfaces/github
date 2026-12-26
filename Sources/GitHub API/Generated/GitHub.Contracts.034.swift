public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item.Deployment {
    public struct Status: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let deploymentId: Int64
        package let statusId: Int64
    }
}

extension GitHub.Path.Repos.Item.Deployment {
    public func status(_ statusId: Int64) -> GitHub.Path.Repos.Item.Deployment.Status { .init(contract: contract, owner: owner, repo: repo, deploymentId: deploymentId, statusId: statusId) }
}

extension GitHub.Path.Repos.Item.Deployment.Status {
    public func get() async throws(GitHub.Failure) -> GitHub.DeploymentStatus {
        try await self.contract.repos.deployments.statuses.get(owner: self.owner, repo: self.repo, deploymentId: self.deploymentId, statusId: self.statusId)
    }
}
