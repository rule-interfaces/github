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
    public struct Installation: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var repositorySelection: GitHub.Installation.RepositorySelection
        public var accessTokensUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var repositoriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var appId: Int64
        public var targetId: Int64
        public var targetType: Swift.String
        public var permissions: GitHub.AppPermissions
        public var events: [Swift.String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var appSlug: Swift.String
        public var account: GitHub.Installation.Account?
        public var clientId: Swift.String?
        public var singleFileName: Swift.String?
        public var hasMultipleSingleFiles: Bool?
        public var singleFilePaths: [Swift.String]?
        public var suspendedBy: GitHub.NullableSimpleUser?
        public var suspendedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contactEmail: Swift.String?

        public init(
            id: Int64,
            repositorySelection: GitHub.Installation.RepositorySelection,
            accessTokensUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            repositoriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            appId: Int64,
            targetId: Int64,
            targetType: Swift.String,
            permissions: GitHub.AppPermissions,
            events: [Swift.String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            appSlug: Swift.String,
            account: GitHub.Installation.Account? = nil,
            clientId: Swift.String? = nil,
            singleFileName: Swift.String? = nil,
            hasMultipleSingleFiles: Bool? = nil,
            singleFilePaths: [Swift.String]? = nil,
            suspendedBy: GitHub.NullableSimpleUser? = nil,
            suspendedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contactEmail: Swift.String? = nil
        ) {
            self.id = id
            self.repositorySelection = repositorySelection
            self.accessTokensUrl = accessTokensUrl
            self.repositoriesUrl = repositoriesUrl
            self.htmlUrl = htmlUrl
            self.appId = appId
            self.targetId = targetId
            self.targetType = targetType
            self.permissions = permissions
            self.events = events
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.appSlug = appSlug
            self.account = account
            self.clientId = clientId
            self.singleFileName = singleFileName
            self.hasMultipleSingleFiles = hasMultipleSingleFiles
            self.singleFilePaths = singleFilePaths
            self.suspendedBy = suspendedBy
            self.suspendedAt = suspendedAt
            self.contactEmail = contactEmail
        }
    }
}

extension GitHub.Installation.Account {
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

extension GitHub.Installation.RepositorySelection {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension GitHub.Installation {
    public enum Account: Hashable, Sendable, JSON.Coded {
        indirect case simpleUser(GitHub.SimpleUser)
        indirect case enterprise(GitHub.Enterprise)
        case other(JSON)
    }
}

extension GitHub.Installation {
    public enum RepositorySelection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case selected
        case other(Swift.String)
    }
}
