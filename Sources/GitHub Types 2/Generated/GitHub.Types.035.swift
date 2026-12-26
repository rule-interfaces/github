public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRoleAssignment: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var name: Swift.String
        public var slug: Swift.String
        public var permission: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var membersUrl: Swift.String
        public var repositoriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var type: GitHub.TeamRoleAssignment.TypeValue
        public var assignment: GitHub.TeamRoleAssignment.Assignment?
        public var description: Swift.String?
        public var privacy: Swift.String?
        public var notificationSetting: Swift.String?
        public var permissions: GitHub.TeamRoleAssignment.Permissions?
        public var parent: GitHub.NullableTeamSimple?
        public var organizationId: Int64?
        public var enterpriseId: Int64?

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
            type: GitHub.TeamRoleAssignment.TypeValue,
            assignment: GitHub.TeamRoleAssignment.Assignment? = nil,
            description: Swift.String? = nil,
            privacy: Swift.String? = nil,
            notificationSetting: Swift.String? = nil,
            permissions: GitHub.TeamRoleAssignment.Permissions? = nil,
            parent: GitHub.NullableTeamSimple? = nil,
            organizationId: Int64? = nil,
            enterpriseId: Int64? = nil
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
            self.assignment = assignment
            self.description = description
            self.privacy = privacy
            self.notificationSetting = notificationSetting
            self.permissions = permissions
            self.parent = parent
            self.organizationId = organizationId
            self.enterpriseId = enterpriseId
        }
    }
}

extension GitHub.TeamRoleAssignment.Assignment {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "indirect": .indirect
            case "mixed": .mixed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .direct: "direct"
        case .indirect: "indirect"
        case .mixed: "mixed"
        case .other(let value): value
        }
    }
}

extension GitHub.TeamRoleAssignment.TypeValue {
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

extension GitHub.TeamRoleAssignment {
    public enum Assignment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case indirect
        case mixed
        case other(Swift.String)
    }
}

extension GitHub.TeamRoleAssignment {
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

extension GitHub.TeamRoleAssignment {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case organization
        case other(Swift.String)
    }
}
