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
    public struct DeploymentRecord: DeploymentRecord.Interface, Sendable {
        public protocol Interface {
            var cluster: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster { get }
            func create(
                org: Swift.String,
                _ request: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Request.Create
            ) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Reply.Create
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord: HTTP.Interface {}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "artifacts/metadata/deployment-record"
        HTTP.Body.json(GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Request.Create.self)
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var digest: Swift.String
        public var status: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Request.Create.Status
        public var logicalEnvironment: Swift.String
        public var deploymentName: Swift.String
        public var version: Swift.String?
        public var physicalEnvironment: Swift.String?
        public var cluster: Swift.String?
        public var tags: [Swift.String: Swift.String]?
        public var runtimeRisks: [GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Request.Create.RuntimeRisks]?
        public var githubRepository: Swift.String?
        public var returnRecords: Bool?

        public init(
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
        ) {
            self.name = name
            self.digest = digest
            self.status = status
            self.logicalEnvironment = logicalEnvironment
            self.deploymentName = deploymentName
            self.version = version
            self.physicalEnvironment = physicalEnvironment
            self.cluster = cluster
            self.tags = tags
            self.runtimeRisks = runtimeRisks
            self.githubRepository = githubRepository
            self.returnRecords = returnRecords
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var deploymentRecords: [GitHub.ArtifactDeploymentRecord]?

        public init(totalCount: Int64, deploymentRecords: [GitHub.ArtifactDeploymentRecord]? = nil) {
            self.totalCount = totalCount
            self.deploymentRecords = deploymentRecords
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Request.Create.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "deployed": .deployed
            case "decommissioned": .decommissioned
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .deployed: "deployed"
        case .decommissioned: "decommissioned"
        case .other(let value): value
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Request.Create.RuntimeRisks {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "critical-resource": .criticalResource
            case "internet-exposed": .internetExposed
            case "lateral-movement": .lateralMovement
            case "sensitive-data": .sensitiveData
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .criticalResource: "critical-resource"
        case .internetExposed: "internet-exposed"
        case .lateralMovement: "lateral-movement"
        case .sensitiveData: "sensitive-data"
        case .other(let value): value
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deployed
        case decommissioned
        case other(Swift.String)
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Request.Create {
    public enum RuntimeRisks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case criticalResource
        case internetExposed
        case lateralMovement
        case sensitiveData
        case other(Swift.String)
    }
}
