public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgMembership: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var state: GitHub.OrgMembership.State
        public var role: GitHub.OrgMembership.Role
        public var organizationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var organization: GitHub.OrganizationSimple
        public var directMembership: Bool?
        public var enterpriseTeamsProvidingIndirectMembership: [Swift.String]?
        public var user: GitHub.NullableSimpleUser?
        public var permissions: GitHub.OrgMembership.Permissions?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            state: GitHub.OrgMembership.State,
            role: GitHub.OrgMembership.Role,
            organizationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            organization: GitHub.OrganizationSimple,
            directMembership: Bool? = nil,
            enterpriseTeamsProvidingIndirectMembership: [Swift.String]? = nil,
            user: GitHub.NullableSimpleUser? = nil,
            permissions: GitHub.OrgMembership.Permissions? = nil
        ) {
            self.url = url
            self.state = state
            self.role = role
            self.organizationUrl = organizationUrl
            self.organization = organization
            self.directMembership = directMembership
            self.enterpriseTeamsProvidingIndirectMembership = enterpriseTeamsProvidingIndirectMembership
            self.user = user
            self.permissions = permissions
        }
    }
}

extension GitHub.OrgMembership.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension GitHub.OrgMembership.Role {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "member": .member
            case "billing_manager": .billingManager
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .admin: "admin"
        case .member: "member"
        case .billingManager: "billing_manager"
        case .other(let value): value
        }
    }
}

extension GitHub.OrgMembership {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case other(Swift.String)
    }
}

extension GitHub.OrgMembership {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case member
        case billingManager
        case other(Swift.String)
    }
}

extension GitHub.OrgMembership {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var canCreateRepository: Bool

        public init(canCreateRepository: Bool) {
            self.canCreateRepository = canCreateRepository
        }
    }
}
