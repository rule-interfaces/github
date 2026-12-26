public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Artifacts.Metadata.DeploymentRecord.ClusterStep {
    public struct Job: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let cluster: Swift.String
        package let jobId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Artifacts.Metadata.DeploymentRecord.ClusterStep {
    public func job(_ jobId: Int64) -> GitHub.Path.Orgs.Item.Artifacts.Metadata.DeploymentRecord.ClusterStep.Job { .init(contract: contract, org: org, cluster: cluster, jobId: jobId) }
}

extension GitHub.Path.Orgs.Item.Artifacts.Metadata.DeploymentRecord.ClusterStep.Job {
    public func list() async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Reply.List {
        try await self.contract.orgs.artifacts.metadata.deploymentRecord.cluster.jobs.list(org: self.org, cluster: self.cluster, jobId: self.jobId)
    }
}
