public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: Int64
        public var nodeId: Swift.String
        public var sha: Swift.String
        public var ref: Swift.String
        public var task: Swift.String
        public var payload: GitHub.Deployment.Payload
        public var environment: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var statusesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var repositoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var originalEnvironment: Swift.String?
        public var description: Swift.String?
        public var creator: GitHub.NullableSimpleUser?
        public var transientEnvironment: Bool?
        public var productionEnvironment: Bool?
        public var performedViaGithubApp: GitHub.NullableIntegration?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: Int64,
            nodeId: Swift.String,
            sha: Swift.String,
            ref: Swift.String,
            task: Swift.String,
            payload: GitHub.Deployment.Payload,
            environment: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            statusesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            repositoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            originalEnvironment: Swift.String? = nil,
            description: Swift.String? = nil,
            creator: GitHub.NullableSimpleUser? = nil,
            transientEnvironment: Bool? = nil,
            productionEnvironment: Bool? = nil,
            performedViaGithubApp: GitHub.NullableIntegration? = nil
        ) {
            self.url = url
            self.id = id
            self.nodeId = nodeId
            self.sha = sha
            self.ref = ref
            self.task = task
            self.payload = payload
            self.environment = environment
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.statusesUrl = statusesUrl
            self.repositoryUrl = repositoryUrl
            self.originalEnvironment = originalEnvironment
            self.description = description
            self.creator = creator
            self.transientEnvironment = transientEnvironment
            self.productionEnvironment = productionEnvironment
            self.performedViaGithubApp = performedViaGithubApp
        }
    }
}

extension GitHub.Deployment.Payload {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .text(let value): try Swift.String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.Deployment {
    public enum Payload: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case text(Swift.String)
        case other(JSON)
    }
}
