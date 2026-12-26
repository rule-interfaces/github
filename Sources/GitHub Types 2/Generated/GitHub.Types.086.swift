public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NullableIntegration: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var owner: GitHub.NullableIntegration.Owner
        public var name: Swift.String
        public var externalUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var permissions: GitHub.NullableIntegration.Permissions
        public var events: [Swift.String]
        public var slug: Swift.String?
        public var clientId: Swift.String?
        public var description: Swift.String?
        public var installationsCount: Int64?

        public init(
            id: Int64,
            nodeId: Swift.String,
            owner: GitHub.NullableIntegration.Owner,
            name: Swift.String,
            externalUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            permissions: GitHub.NullableIntegration.Permissions,
            events: [Swift.String],
            slug: Swift.String? = nil,
            clientId: Swift.String? = nil,
            description: Swift.String? = nil,
            installationsCount: Int64? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.owner = owner
            self.name = name
            self.externalUrl = externalUrl
            self.htmlUrl = htmlUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.permissions = permissions
            self.events = events
            self.slug = slug
            self.clientId = clientId
            self.description = description
            self.installationsCount = installationsCount
        }
    }
}

extension GitHub.NullableIntegration.Owner {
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

extension GitHub.NullableIntegration {
    public enum Owner: Hashable, Sendable, JSON.Coded {
        indirect case simpleUser(GitHub.SimpleUser)
        indirect case enterprise(GitHub.Enterprise)
        case other(JSON)
    }
}

extension GitHub.NullableIntegration {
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
