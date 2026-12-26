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
    public struct TeamFull: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var name: Swift.String
        public var slug: Swift.String
        public var permission: Swift.String
        public var membersUrl: Swift.String
        public var repositoriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var membersCount: Int64
        public var reposCount: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var organization: GitHub.TeamOrganization
        public var type: GitHub.TeamFull.TypeValue
        public var description: Swift.String?
        public var privacy: GitHub.TeamFull.Privacy?
        public var notificationSetting: GitHub.TeamFull.NotificationSetting?
        public var parent: GitHub.NullableTeamSimple?
        public var ldapDn: Swift.String?
        public var organizationId: Int64?
        public var enterpriseId: Int64?

        public init(
            id: Int64,
            nodeId: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            name: Swift.String,
            slug: Swift.String,
            permission: Swift.String,
            membersUrl: Swift.String,
            repositoriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            membersCount: Int64,
            reposCount: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            organization: GitHub.TeamOrganization,
            type: GitHub.TeamFull.TypeValue,
            description: Swift.String? = nil,
            privacy: GitHub.TeamFull.Privacy? = nil,
            notificationSetting: GitHub.TeamFull.NotificationSetting? = nil,
            parent: GitHub.NullableTeamSimple? = nil,
            ldapDn: Swift.String? = nil,
            organizationId: Int64? = nil,
            enterpriseId: Int64? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.htmlUrl = htmlUrl
            self.name = name
            self.slug = slug
            self.permission = permission
            self.membersUrl = membersUrl
            self.repositoriesUrl = repositoriesUrl
            self.membersCount = membersCount
            self.reposCount = reposCount
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organization = organization
            self.type = type
            self.description = description
            self.privacy = privacy
            self.notificationSetting = notificationSetting
            self.parent = parent
            self.ldapDn = ldapDn
            self.organizationId = organizationId
            self.enterpriseId = enterpriseId
        }
    }
}

extension GitHub.TeamFull.Privacy {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "closed": .closed
            case "secret": .secret
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .closed: "closed"
        case .secret: "secret"
        case .other(let value): value
        }
    }
}

extension GitHub.TeamFull.NotificationSetting {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "notifications_enabled": .notificationsEnabled
            case "notifications_disabled": .notificationsDisabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .notificationsEnabled: "notifications_enabled"
        case .notificationsDisabled: "notifications_disabled"
        case .other(let value): value
        }
    }
}

extension GitHub.TeamFull.TypeValue {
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

extension GitHub.TeamFull {
    public enum Privacy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case secret
        case other(Swift.String)
    }
}

extension GitHub.TeamFull {
    public enum NotificationSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notificationsEnabled
        case notificationsDisabled
        case other(Swift.String)
    }
}

extension GitHub.TeamFull {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case organization
        case other(Swift.String)
    }
}
