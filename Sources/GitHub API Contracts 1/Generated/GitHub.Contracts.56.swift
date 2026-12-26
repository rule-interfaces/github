public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts1.Orgs.Artifacts.Metadata {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StorageRecords: StorageRecords.Interface, Sendable {
        public protocol Interface {
            func list(org: Swift.String, subjectDigest: Swift.String) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecords.Reply.List
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecords: HTTP.Interface {}

extension GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecords.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "artifacts"
        HTTP.Segments.Reserved<Swift.String>(following: 2)
        "metadata/storage-records"
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecords {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecords.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var storageRecords: [GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecords.Reply.List.StorageRecords]?

        public init(totalCount: Int64? = nil, storageRecords: [GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecords.Reply.List.StorageRecords]? = nil) {
            self.totalCount = totalCount
            self.storageRecords = storageRecords
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecords.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageRecords: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: Swift.String?
        public var digest: Swift.String?
        public var artifactUrl: Swift.String?
        public var registryUrl: Swift.String?
        public var repository: Swift.String?
        public var status: Swift.String?
        public var createdAt: Swift.String?
        public var updatedAt: Swift.String?

        public init(
            id: Int64? = nil,
            name: Swift.String? = nil,
            digest: Swift.String? = nil,
            artifactUrl: Swift.String? = nil,
            registryUrl: Swift.String? = nil,
            repository: Swift.String? = nil,
            status: Swift.String? = nil,
            createdAt: Swift.String? = nil,
            updatedAt: Swift.String? = nil
        ) {
            self.id = id
            self.name = name
            self.digest = digest
            self.artifactUrl = artifactUrl
            self.registryUrl = registryUrl
            self.repository = repository
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
