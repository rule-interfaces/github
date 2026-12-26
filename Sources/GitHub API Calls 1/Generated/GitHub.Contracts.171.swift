public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Artifacts.Item.Metadata {
    public struct DeploymentRecords: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let subjectDigest: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Artifacts.Item.Metadata {
    public var deploymentRecords: GitHub.Path.Orgs.Item.Artifacts.Item.Metadata.DeploymentRecords { .init(contract: contract, org: org, subjectDigest: subjectDigest) }
}

extension GitHub.Path.Orgs.Item.Artifacts.Item.Metadata.DeploymentRecords {
    public func list() async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecords.Reply.List {
        try await self.contract.orgs.artifacts.metadata.deploymentRecords.list(org: self.org, subjectDigest: self.subjectDigest)
    }
}
