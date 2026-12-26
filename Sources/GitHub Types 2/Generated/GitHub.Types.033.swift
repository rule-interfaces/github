public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Team: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var name: Swift.String
        public var slug: Swift.String
        public var permission: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var membersUrl: Swift.String
        public var repositoriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var type: GitHub.Team.TypeValue
        public var description: Swift.String?
        public var privacy: Swift.String?
        public var notificationSetting: Swift.String?
        public var permissions: GitHub.Team.Permissions?
        public var accessSource: GitHub.Team.AccessSource?
        public var organizationId: Int64?
        public var enterpriseId: Int64?
        public var parent: GitHub.NullableTeamSimple?

        public init(
            id: Int64,
            nodeId: Swift.String,
            name: Swift.String,
            slug: Swift.String,
            permission: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            membersUrl: Swift.String,
            repositoriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            type: GitHub.Team.TypeValue,
            description: Swift.String? = nil,
            privacy: Swift.String? = nil,
            notificationSetting: Swift.String? = nil,
            permissions: GitHub.Team.Permissions? = nil,
            accessSource: GitHub.Team.AccessSource? = nil,
            organizationId: Int64? = nil,
            enterpriseId: Int64? = nil,
            parent: GitHub.NullableTeamSimple? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.slug = slug
            self.permission = permission
            self.url = url
            self.htmlUrl = htmlUrl
            self.membersUrl = membersUrl
            self.repositoriesUrl = repositoriesUrl
            self.type = type
            self.description = description
            self.privacy = privacy
            self.notificationSetting = notificationSetting
            self.permissions = permissions
            self.accessSource = accessSource
            self.organizationId = organizationId
            self.enterpriseId = enterpriseId
            self.parent = parent
        }
    }
}

extension GitHub.Team.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enterprise": .enterprise
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enterprise: "enterprise"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension GitHub.Team.AccessSource {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "organization": .organization
            case "enterprise": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .direct: "direct"
        case .organization: "organization"
        case .enterprise: "enterprise"
        case .other(let value): value
        }
    }
}

extension GitHub.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var pull: Bool
        public var triage: Bool
        public var push: Bool
        public var maintain: Bool
        public var admin: Bool

        public init(pull: Bool, triage: Bool, push: Bool, maintain: Bool, admin: Bool) {
            self.pull = pull
            self.triage = triage
            self.push = push
            self.maintain = maintain
            self.admin = admin
        }
    }
}

extension GitHub.Team {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case organization
        case other(Swift.String)
    }
}

extension GitHub.Team {
    public enum AccessSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case organization
        case enterprise
        case other(Swift.String)
    }
}
