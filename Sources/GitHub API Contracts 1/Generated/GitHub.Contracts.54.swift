public import Coder
public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHubContracts1.Orgs.Artifacts.Metadata {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StorageRecord: StorageRecord.Interface, Sendable {
        public protocol Interface {
            func create(
                org: Swift.String,
                _ request: GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord.Request.Create
            ) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord.Reply.Create
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord: HTTP.Interface {}

extension GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "artifacts/metadata/storage-record"
        HTTP.Body.json(GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord.Request.Create.self)
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var digest: Swift.String
        public var registryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var version: Swift.String?
        public var artifactUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var path: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var repository: Swift.String?
        public var status: GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord.Request.Create.Status?
        public var githubRepository: Swift.String?
        public var returnRecords: Bool?

        public init(
            name: Swift.String,
            digest: Swift.String,
            registryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            version: Swift.String? = nil,
            artifactUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            path: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            repository: Swift.String? = nil,
            status: GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord.Request.Create.Status? = nil,
            githubRepository: Swift.String? = nil,
            returnRecords: Bool? = nil
        ) {
            self.name = name
            self.digest = digest
            self.registryUrl = registryUrl
            self.version = version
            self.artifactUrl = artifactUrl
            self.path = path
            self.repository = repository
            self.status = status
            self.githubRepository = githubRepository
            self.returnRecords = returnRecords
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var storageRecords: [GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord.Reply.Create.StorageRecords]?

        public init(totalCount: Int64, storageRecords: [GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord.Reply.Create.StorageRecords]? = nil) {
            self.totalCount = totalCount
            self.storageRecords = storageRecords
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord.Request.Create.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "active": .active
            case "eol": .eol
            case "deleted": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .active: "active"
        case .eol: "eol"
        case .deleted: "deleted"
        case .other(let value): value
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case eol
        case deleted
        case other(Swift.String)
    }
}

extension GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord.Reply.Create {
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
