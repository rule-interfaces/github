public import Coder
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHubContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AppManifests: AppManifests.Interface, Sendable {
        public protocol Interface {
            func conversions(code: Swift.String) async throws(GitHub.Failure) -> GitHubContracts8.AppManifests.Reply.Conversions
        }
    }
}

extension GitHubContracts8.AppManifests: HTTP.Interface {}

extension GitHubContracts8.AppManifests.Conversions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "app-manifests"
        \.code
        "conversions"
    }
}

extension GitHubContracts8.AppManifests {
    public enum Reply {}
}

extension GitHubContracts8.AppManifests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conversions: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var clientId: Swift.String
        public var owner: GitHubContracts8.AppManifests.Reply.Conversions.Owner
        public var name: Swift.String
        public var externalUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var permissions: GitHubContracts8.AppManifests.Reply.Conversions.Permissions
        public var events: [Swift.String]
        public var clientSecret: Swift.String
        public var pem: Swift.String
        public var slug: Swift.String?
        public var description: Swift.String?
        public var installationsCount: Int64?
        public var webhookSecret: Swift.String?
        @Rest
        public var additional: [Swift.String: JSON]

        public init(
            id: Int64,
            nodeId: Swift.String,
            clientId: Swift.String,
            owner: GitHubContracts8.AppManifests.Reply.Conversions.Owner,
            name: Swift.String,
            externalUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            permissions: GitHubContracts8.AppManifests.Reply.Conversions.Permissions,
            events: [Swift.String],
            clientSecret: Swift.String,
            pem: Swift.String,
            slug: Swift.String? = nil,
            description: Swift.String? = nil,
            installationsCount: Int64? = nil,
            webhookSecret: Swift.String? = nil,
            additional: [Swift.String: JSON] = [:]
        ) {
            self.id = id
            self.nodeId = nodeId
            self.clientId = clientId
            self.owner = owner
            self.name = name
            self.externalUrl = externalUrl
            self.htmlUrl = htmlUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.permissions = permissions
            self.events = events
            self.clientSecret = clientSecret
            self.pem = pem
            self.slug = slug
            self.description = description
            self.installationsCount = installationsCount
            self.webhookSecret = webhookSecret
            self.additional = additional
        }
    }
}

extension GitHubContracts8.AppManifests.Reply.Conversions.Owner {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject
                    && GitHub.has(
                        json,
                        [
                            "avatar_url",
                            "events_url",
                            "followers_url",
                            "following_url",
                            "gists_url",
                            "html_url",
                            "id",
                            "node_id",
                            "login",
                            "organizations_url",
                            "received_events_url",
                            "repos_url",
                            "site_admin",
                            "starred_url",
                            "subscriptions_url",
                            "type",
                            "url",
                        ]
                    )
                {
                    return .simpleUser(try GitHub.SimpleUser.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "name", "slug", "html_url", "avatar_url"]) { return .enterprise(try GitHub.Enterprise.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .simpleUser(let value): try GitHub.SimpleUser.coder.json(value)
                case .enterprise(let value): try GitHub.Enterprise.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts8.AppManifests.Reply.Conversions {
    public enum Owner: Hashable, Sendable, JSON.Coded {
        indirect case simpleUser(GitHub.SimpleUser)
        indirect case enterprise(GitHub.Enterprise)
        case other(JSON)
    }
}

extension GitHubContracts8.AppManifests.Reply.Conversions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var issues: Swift.String?
        public var checks: Swift.String?
        public var metadata: Swift.String?
        public var contents: Swift.String?
        public var deployments: Swift.String?
        @Rest
        public var additional: [Swift.String: Swift.String]

        public init(
            issues: Swift.String? = nil,
            checks: Swift.String? = nil,
            metadata: Swift.String? = nil,
            contents: Swift.String? = nil,
            deployments: Swift.String? = nil,
            additional: [Swift.String: Swift.String] = [:]
        ) {
            self.issues = issues
            self.checks = checks
            self.metadata = metadata
            self.contents = contents
            self.deployments = deployments
            self.additional = additional
        }
    }
}
