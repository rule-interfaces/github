public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NullableTeamSimple: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var membersUrl: Swift.String
        public var name: Swift.String
        public var permission: Swift.String
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var repositoriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var slug: Swift.String
        public var type: GitHub.NullableTeamSimple.TypeValue
        public var description: Swift.String?
        public var privacy: Swift.String?
        public var notificationSetting: Swift.String?
        public var ldapDn: Swift.String?
        public var organizationId: Int64?
        public var enterpriseId: Int64?

        public init(
            id: Int64,
            nodeId: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            membersUrl: Swift.String,
            name: Swift.String,
            permission: Swift.String,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            repositoriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            slug: Swift.String,
            type: GitHub.NullableTeamSimple.TypeValue,
            description: Swift.String? = nil,
            privacy: Swift.String? = nil,
            notificationSetting: Swift.String? = nil,
            ldapDn: Swift.String? = nil,
            organizationId: Int64? = nil,
            enterpriseId: Int64? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.membersUrl = membersUrl
            self.name = name
            self.permission = permission
            self.htmlUrl = htmlUrl
            self.repositoriesUrl = repositoriesUrl
            self.slug = slug
            self.type = type
            self.description = description
            self.privacy = privacy
            self.notificationSetting = notificationSetting
            self.ldapDn = ldapDn
            self.organizationId = organizationId
            self.enterpriseId = enterpriseId
        }
    }
}

extension GitHub.NullableTeamSimple.TypeValue {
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

extension GitHub.NullableTeamSimple {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case organization
        case other(Swift.String)
    }
}
