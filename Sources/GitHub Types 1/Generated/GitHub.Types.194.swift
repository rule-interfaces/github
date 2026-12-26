public import Coder
public import GitHub
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnterpriseTeam: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var slug: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var membersUrl: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: Swift.String?
        public var syncToOrganizations: Swift.String?
        public var organizationSelectionType: Swift.String?
        public var groupId: Swift.String?
        public var groupName: Swift.String?
        public var notificationSetting: GitHub.EnterpriseTeam.NotificationSetting?

        public init(
            id: Int64,
            name: Swift.String,
            slug: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            membersUrl: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: Swift.String? = nil,
            syncToOrganizations: Swift.String? = nil,
            organizationSelectionType: Swift.String? = nil,
            groupId: Swift.String? = nil,
            groupName: Swift.String? = nil,
            notificationSetting: GitHub.EnterpriseTeam.NotificationSetting? = nil
        ) {
            self.id = id
            self.name = name
            self.slug = slug
            self.url = url
            self.htmlUrl = htmlUrl
            self.membersUrl = membersUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.syncToOrganizations = syncToOrganizations
            self.organizationSelectionType = organizationSelectionType
            self.groupId = groupId
            self.groupName = groupName
            self.notificationSetting = notificationSetting
        }
    }
}

extension GitHub.EnterpriseTeam.NotificationSetting {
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

extension GitHub.EnterpriseTeam {
    public enum NotificationSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notificationsEnabled
        case notificationsDisabled
        case other(Swift.String)
    }
}
