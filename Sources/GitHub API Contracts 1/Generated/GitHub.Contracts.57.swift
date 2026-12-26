public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts1.Orgs.Artifacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            var deploymentRecord: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord { get }
            var storageRecord: GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord { get }
            var deploymentRecords: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecords { get }
            var storageRecords: GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecords { get }
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata: HTTP.Interface {}
