public import Coder
public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHubContracts5.Repos.DependencyGraph {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshots: Snapshots.Interface, Sendable {
        public protocol Interface {
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts5.Repos.DependencyGraph.Snapshots.Request.Create
            ) async throws(GitHub.Failure) -> GitHubContracts5.Repos.DependencyGraph.Snapshots.Reply.Create
        }
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Snapshots: HTTP.Interface {}

extension GitHubContracts5.Repos.DependencyGraph.Snapshots.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "dependency-graph/snapshots"
        HTTP.Body.json(GitHubContracts5.Repos.DependencyGraph.Snapshots.Request.Create.self)
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Snapshots {
    public enum Request {}
}

extension GitHubContracts5.Repos.DependencyGraph.Snapshots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        public var job: GitHubContracts5.Repos.DependencyGraph.Snapshots.Request.Create.Job
        public var sha: Swift.String
        public var ref: Swift.String
        public var detector: GitHubContracts5.Repos.DependencyGraph.Snapshots.Request.Create.Detector
        public var scanned: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var metadata: [Swift.String: GitHubContracts5.Repos.DependencyGraph.Snapshots.Request.Create.Metadata]?
        public var manifests: [Swift.String: GitHub.Manifest]?

        public init(
            version: Int64,
            job: GitHubContracts5.Repos.DependencyGraph.Snapshots.Request.Create.Job,
            sha: Swift.String,
            ref: Swift.String,
            detector: GitHubContracts5.Repos.DependencyGraph.Snapshots.Request.Create.Detector,
            scanned: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            metadata: [Swift.String: GitHubContracts5.Repos.DependencyGraph.Snapshots.Request.Create.Metadata]? = nil,
            manifests: [Swift.String: GitHub.Manifest]? = nil
        ) {
            self.version = version
            self.job = job
            self.sha = sha
            self.ref = ref
            self.detector = detector
            self.scanned = scanned
            self.metadata = metadata
            self.manifests = manifests
        }
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Snapshots {
    public enum Reply {}
}

extension GitHubContracts5.Repos.DependencyGraph.Snapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var createdAt: Swift.String
        public var result: Swift.String
        public var message: Swift.String

        public init(id: Int64, createdAt: Swift.String, result: Swift.String, message: Swift.String) {
            self.id = id
            self.createdAt = createdAt
            self.result = result
            self.message = message
        }
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Snapshots.Request.Create.Metadata {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Snapshots.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Job: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var correlator: Swift.String
        public var htmlUrl: Swift.String?

        public init(id: Swift.String, correlator: Swift.String, htmlUrl: Swift.String? = nil) {
            self.id = id
            self.correlator = correlator
            self.htmlUrl = htmlUrl
        }
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Snapshots.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Detector: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var version: Swift.String
        public var url: Swift.String

        public init(name: Swift.String, version: Swift.String, url: Swift.String) {
            self.name = name
            self.version = version
            self.url = url
        }
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Snapshots.Request.Create {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}
