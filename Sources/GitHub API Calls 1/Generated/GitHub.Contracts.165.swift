public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Artifacts.Metadata.DeploymentRecord {
    public struct ClusterStep: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let cluster: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Artifacts.Metadata.DeploymentRecord {
    public func cluster(_ cluster: Swift.String) -> GitHub.Path.Orgs.Item.Artifacts.Metadata.DeploymentRecord.ClusterStep { .init(contract: contract, org: org, cluster: cluster) }
}

extension GitHub.Path.Orgs.Item.Artifacts.Metadata.DeploymentRecord.ClusterStep {
    public func update(
        logicalEnvironment: Swift.String,
        deployments: [GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Request.Update.Deployments],
        physicalEnvironment: Swift.String? = nil,
        partialSuccess: Bool? = nil,
        returnRecords: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateReply {
        try await self.contract.orgs.artifacts.metadata.deploymentRecord.cluster.update(
            org: self.org,
            cluster: self.cluster,
            GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Request.Update(
                logicalEnvironment: logicalEnvironment,
                deployments: deployments,
                physicalEnvironment: physicalEnvironment,
                partialSuccess: partialSuccess,
                returnRecords: returnRecords
            )
        ).body
    }

    public func updateReply(
        logicalEnvironment: Swift.String,
        deployments: [GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Request.Update.Deployments],
        physicalEnvironment: Swift.String? = nil,
        partialSuccess: Bool? = nil,
        returnRecords: Bool? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateReply> {
        try await self.contract.orgs.artifacts.metadata.deploymentRecord.cluster.update(
            org: self.org,
            cluster: self.cluster,
            GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Request.Update(
                logicalEnvironment: logicalEnvironment,
                deployments: deployments,
                physicalEnvironment: physicalEnvironment,
                partialSuccess: partialSuccess,
                returnRecords: returnRecords
            )
        )
    }
}
