public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Artifacts.Metadata.DeploymentRecord.ClusterStep {
    public struct Jobs: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let cluster: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Artifacts.Metadata.DeploymentRecord.ClusterStep {
    public var jobs: GitHub.Path.Orgs.Item.Artifacts.Metadata.DeploymentRecord.ClusterStep.Jobs { .init(contract: contract, org: org, cluster: cluster) }
}

extension GitHub.Path.Orgs.Item.Artifacts.Metadata.DeploymentRecord.ClusterStep.Jobs {
    public func create(
        logicalEnvironment: Swift.String,
        deployments: [GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Request.Create.Deployments],
        physicalEnvironment: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Reply.Create {
        try await self.contract.orgs.artifacts.metadata.deploymentRecord.cluster.jobs.create(
            org: self.org,
            cluster: self.cluster,
            GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Request.Create(
                logicalEnvironment: logicalEnvironment,
                deployments: deployments,
                physicalEnvironment: physicalEnvironment
            )
        )
    }
}
