public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Artifacts.Metadata {
    public struct DeploymentRecord: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Artifacts.Metadata {
    public var deploymentRecord: GitHub.Path.Orgs.Item.Artifacts.Metadata.DeploymentRecord { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Artifacts.Metadata.DeploymentRecord {
    public func create(
        name: Swift.String,
        digest: Swift.String,
        status: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Request.Create.Status,
        logicalEnvironment: Swift.String,
        deploymentName: Swift.String,
        version: Swift.String? = nil,
        physicalEnvironment: Swift.String? = nil,
        cluster: Swift.String? = nil,
        tags: [Swift.String: Swift.String]? = nil,
        runtimeRisks: [GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Request.Create.RuntimeRisks]? = nil,
        githubRepository: Swift.String? = nil,
        returnRecords: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Reply.Create {
        try await self.contract.orgs.artifacts.metadata.deploymentRecord.create(
            org: self.org,
            GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Request.Create(
                name: name,
                digest: digest,
                status: status,
                logicalEnvironment: logicalEnvironment,
                deploymentName: deploymentName,
                version: version,
                physicalEnvironment: physicalEnvironment,
                cluster: cluster,
                tags: tags,
                runtimeRisks: runtimeRisks,
                githubRepository: githubRepository,
                returnRecords: returnRecords
            )
        )
    }
}
