public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts1.Orgs.Artifacts.Metadata {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeploymentRecords: DeploymentRecords.Interface, Sendable {
        public protocol Interface {
            func list(org: Swift.String, subjectDigest: Swift.String) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecords.Reply.List
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecords: HTTP.Interface {}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecords.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "artifacts"
        \.subjectDigest
        "metadata/deployment-records"
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecords {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecords.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var deploymentRecords: [GitHub.ArtifactDeploymentRecord]?

        public init(totalCount: Int64? = nil, deploymentRecords: [GitHub.ArtifactDeploymentRecord]? = nil) {
            self.totalCount = totalCount
            self.deploymentRecords = deploymentRecords
        }
    }
}
