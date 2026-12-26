public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationRole: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var permissions: [Swift.String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: Swift.String?
        public var baseRole: GitHub.OrganizationRole.BaseRole?
        public var source: GitHub.OrganizationRole.Source?
        public var organization: GitHub.NullableSimpleUser?

        public init(
            id: Int64,
            name: Swift.String,
            permissions: [Swift.String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: Swift.String? = nil,
            baseRole: GitHub.OrganizationRole.BaseRole? = nil,
            source: GitHub.OrganizationRole.Source? = nil,
            organization: GitHub.NullableSimpleUser? = nil
        ) {
            self.id = id
            self.name = name
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.baseRole = baseRole
            self.source = source
            self.organization = organization
        }
    }
}

extension GitHub.OrganizationRole.BaseRole {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "triage": .triage
            case "moderate": .moderate
            case "write": .write
            case "maintain": .maintain
            case "admin": .admin
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .triage: "triage"
        case .moderate: "moderate"
        case .write: "write"
        case .maintain: "maintain"
        case .admin: "admin"
        case .other(let value): value
        }
    }
}

extension GitHub.OrganizationRole.Source {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Organization": .organization
            case "Enterprise": .enterprise
            case "Predefined": .predefined
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .organization: "Organization"
        case .enterprise: "Enterprise"
        case .predefined: "Predefined"
        case .other(let value): value
        }
    }
}

extension GitHub.OrganizationRole {
    public enum BaseRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case triage
        case moderate
        case write
        case maintain
        case admin
        case other(Swift.String)
    }
}

extension GitHub.OrganizationRole {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case enterprise
        case predefined
        case other(Swift.String)
    }
}
