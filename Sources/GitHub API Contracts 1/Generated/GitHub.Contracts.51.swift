public import Coder
public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func create(
                org: Swift.String,
                cluster: Swift.String,
                _ request: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Request.Create
            ) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Reply.Create
            func list(org: Swift.String, cluster: Swift.String, jobId: Int64) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Reply.List
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs: HTTP.Interface {}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "artifacts/metadata/deployment-record/cluster"
        \.cluster
        "jobs"
        HTTP.Body.json(GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Request.Create.self)
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "artifacts/metadata/deployment-record/cluster"
        \.cluster
        "jobs"
        \.jobId
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var logicalEnvironment: Swift.String
        public var deployments: [GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Request.Create.Deployments]
        public var physicalEnvironment: Swift.String?

        public init(
            logicalEnvironment: Swift.String,
            deployments: [GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Request.Create.Deployments],
            physicalEnvironment: Swift.String? = nil
        ) {
            self.logicalEnvironment = logicalEnvironment
            self.deployments = deployments
            self.physicalEnvironment = physicalEnvironment
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var jobId: Int64
        public var errors: [JSON]?

        public init(jobId: Int64, errors: [JSON]? = nil) {
            self.jobId = jobId
            self.errors = errors
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var jobId: Int64
        public var status: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Reply.List.Status
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var totalCount: Int64?
        public var errors: [JSON]?

        public init(
            jobId: Int64,
            status: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Reply.List.Status,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            totalCount: Int64? = nil,
            errors: [JSON]? = nil
        ) {
            self.jobId = jobId
            self.status = status
            self.startedAt = startedAt
            self.totalCount = totalCount
            self.errors = errors
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Request.Create.Deployments.Status {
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

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Request.Create.Deployments.RuntimeRisks {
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

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Request.Create.Deployments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deployed
        case decommissioned
        case other(Swift.String)
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Request.Create.Deployments {
    public enum RuntimeRisks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case criticalResource
        case internetExposed
        case lateralMovement
        case sensitiveData
        case other(Swift.String)
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployments: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var digest: Swift.String
        public var deploymentName: Swift.String
        public var version: Swift.String?
        public var status: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Request.Create.Deployments.Status?
        public var githubRepository: Swift.String?
        public var tags: [Swift.String: Swift.String]?
        public var runtimeRisks: [GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Request.Create.Deployments.RuntimeRisks]?

        public init(
            name: Swift.String,
            digest: Swift.String,
            deploymentName: Swift.String,
            version: Swift.String? = nil,
            status: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Request.Create.Deployments.Status? = nil,
            githubRepository: Swift.String? = nil,
            tags: [Swift.String: Swift.String]? = nil,
            runtimeRisks: [GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Request.Create.Deployments.RuntimeRisks]? = nil
        ) {
            self.name = name
            self.digest = digest
            self.deploymentName = deploymentName
            self.version = version
            self.status = status
            self.githubRepository = githubRepository
            self.tags = tags
            self.runtimeRisks = runtimeRisks
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Reply.List.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "processing": .processing
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .pending: "pending"
        case .processing: "processing"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Reply.List {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case processing
        case completed
        case failed
        case other(Swift.String)
    }
}
