public import GitHub

extension GitHub.Path.Orgs.Item.Artifacts.Metadata.DeploymentRecord {
    public struct Cluster: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Artifacts.Metadata.DeploymentRecord {
    public var cluster: GitHub.Path.Orgs.Item.Artifacts.Metadata.DeploymentRecord.Cluster { .init(contract: contract, org: org) }
}
