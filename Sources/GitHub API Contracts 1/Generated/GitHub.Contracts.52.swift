public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cluster: Cluster.Interface, Sendable {
        public protocol Interface {
            var jobs: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs { get }
            func update(
                org: Swift.String,
                cluster: Swift.String,
                _ request: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Request.Update
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateReply>
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster: HTTP.Interface {}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "artifacts/metadata/deployment-record/cluster"
        \.cluster
        HTTP.Body.json(GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateReply>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateReply.coder), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var logicalEnvironment: Swift.String
        public var deployments: [GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Request.Update.Deployments]
        public var physicalEnvironment: Swift.String?
        public var partialSuccess: Bool?
        public var returnRecords: Bool?

        public init(
            logicalEnvironment: Swift.String,
            deployments: [GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Request.Update.Deployments],
            physicalEnvironment: Swift.String? = nil,
            partialSuccess: Bool? = nil,
            returnRecords: Bool? = nil
        ) {
            self.logicalEnvironment = logicalEnvironment
            self.deployments = deployments
            self.physicalEnvironment = physicalEnvironment
            self.partialSuccess = partialSuccess
            self.returnRecords = returnRecords
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var deploymentRecords: [GitHub.ArtifactDeploymentRecord]?

        public init(totalCount: Int64, deploymentRecords: [GitHub.ArtifactDeploymentRecord]? = nil) {
            self.totalCount = totalCount
            self.deploymentRecords = deploymentRecords
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateMultiStatus: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var deploymentRecords: [GitHub.ArtifactDeploymentRecord]?
        public var errors: [GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateMultiStatus.Errors]?

        public init(
            totalCount: Int64,
            deploymentRecords: [GitHub.ArtifactDeploymentRecord]? = nil,
            errors: [GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateMultiStatus.Errors]? = nil
        ) {
            self.totalCount = totalCount
            self.deploymentRecords = deploymentRecords
            self.errors = errors
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply {
    public enum UpdateReply: Hashable, Sendable {
        case ok(GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.Update)
        case multiStatus(GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateMultiStatus)
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Request.Update.Deployments.Status {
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

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Request.Update.Deployments.RuntimeRisks {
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

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Request.Update.Deployments {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deployed
        case decommissioned
        case other(Swift.String)
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Request.Update.Deployments {
    public enum RuntimeRisks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case criticalResource
        case internetExposed
        case lateralMovement
        case sensitiveData
        case other(Swift.String)
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployments: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var digest: Swift.String
        public var deploymentName: Swift.String
        public var version: Swift.String?
        public var status: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Request.Update.Deployments.Status?
        public var githubRepository: Swift.String?
        public var tags: [Swift.String: Swift.String]?
        public var runtimeRisks: [GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Request.Update.Deployments.RuntimeRisks]?

        public init(
            name: Swift.String,
            digest: Swift.String,
            deploymentName: Swift.String,
            version: Swift.String? = nil,
            status: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Request.Update.Deployments.Status? = nil,
            githubRepository: Swift.String? = nil,
            tags: [Swift.String: Swift.String]? = nil,
            runtimeRisks: [GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Request.Update.Deployments.RuntimeRisks]? = nil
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

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateMultiStatus.Errors.Cause {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "unauthorized": .unauthorized
            case "not_found": .notFound
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .unauthorized: "unauthorized"
        case .notFound: "not_found"
        case .other(let value): value
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateMultiStatus.Errors {
    public enum Cause: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unauthorized
        case notFound
        case other(Swift.String)
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateMultiStatus.Errors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var digest: Swift.String?
        public var deploymentName: Swift.String?
        public var version: Swift.String?
        public var status: Swift.String?
        public var githubRepository: Swift.String?
        public var tags: [Swift.String: Swift.String]?
        public var runtimeRisks: [Swift.String]?

        public init(
            name: Swift.String? = nil,
            digest: Swift.String? = nil,
            deploymentName: Swift.String? = nil,
            version: Swift.String? = nil,
            status: Swift.String? = nil,
            githubRepository: Swift.String? = nil,
            tags: [Swift.String: Swift.String]? = nil,
            runtimeRisks: [Swift.String]? = nil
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

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateMultiStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var cause: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateMultiStatus.Errors.Cause?
        public var deployment: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateMultiStatus.Errors.Deployment?

        public init(
            cause: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateMultiStatus.Errors.Cause? = nil,
            deployment: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateMultiStatus.Errors.Deployment? = nil
        ) {
            self.cause = cause
            self.deployment = deployment
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateReply {
    static var coder: HTTP.Reply.Cases<GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.Update.coder).parse(&reply))
                case 207: .multiStatus(try HTTP.Reply.JSON(GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateMultiStatus.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.Update.coder).serialize(value, into: &reply)
                case (.multiStatus(let value), 207): try HTTP.Reply.JSON(GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Reply.UpdateMultiStatus.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
