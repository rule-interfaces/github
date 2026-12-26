public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtifactDeploymentRecord: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var digest: Swift.String?
        public var logicalEnvironment: Swift.String?
        public var physicalEnvironment: Swift.String?
        public var cluster: Swift.String?
        public var deploymentName: Swift.String?
        public var tags: [Swift.String: Swift.String]?
        public var runtimeRisks: [GitHub.ArtifactDeploymentRecord.RuntimeRisks]?
        public var createdAt: Swift.String?
        public var updatedAt: Swift.String?
        public var attestationId: Int64?

        public init(
            id: Int64? = nil,
            digest: Swift.String? = nil,
            logicalEnvironment: Swift.String? = nil,
            physicalEnvironment: Swift.String? = nil,
            cluster: Swift.String? = nil,
            deploymentName: Swift.String? = nil,
            tags: [Swift.String: Swift.String]? = nil,
            runtimeRisks: [GitHub.ArtifactDeploymentRecord.RuntimeRisks]? = nil,
            createdAt: Swift.String? = nil,
            updatedAt: Swift.String? = nil,
            attestationId: Int64? = nil
        ) {
            self.id = id
            self.digest = digest
            self.logicalEnvironment = logicalEnvironment
            self.physicalEnvironment = physicalEnvironment
            self.cluster = cluster
            self.deploymentName = deploymentName
            self.tags = tags
            self.runtimeRisks = runtimeRisks
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.attestationId = attestationId
        }
    }
}

extension GitHub.ArtifactDeploymentRecord.RuntimeRisks {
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

extension GitHub.ArtifactDeploymentRecord {
    public enum RuntimeRisks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case criticalResource
        case internetExposed
        case lateralMovement
        case sensitiveData
        case other(Swift.String)
    }
}
