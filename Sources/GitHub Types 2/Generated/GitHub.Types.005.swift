public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationInstallationRequest: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var account: GitHub.IntegrationInstallationRequest.Account
        public var requester: GitHub.SimpleUser
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var nodeId: Swift.String?

        public init(
            id: Int64,
            account: GitHub.IntegrationInstallationRequest.Account,
            requester: GitHub.SimpleUser,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            nodeId: Swift.String? = nil
        ) {
            self.id = id
            self.account = account
            self.requester = requester
            self.createdAt = createdAt
            self.nodeId = nodeId
        }
    }
}

extension GitHub.IntegrationInstallationRequest.Account {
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

extension GitHub.IntegrationInstallationRequest {
    public enum Account: Hashable, Sendable, JSON.Coded {
        indirect case simpleUser(GitHub.SimpleUser)
        indirect case enterprise(GitHub.Enterprise)
        case other(JSON)
    }
}
