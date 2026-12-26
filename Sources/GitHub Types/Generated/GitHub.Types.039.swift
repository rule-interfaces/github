public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryInvitation: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var repository: GitHub.MinimalRepository
        public var permissions: GitHub.RepositoryInvitation.Permissions
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: Swift.String
        public var htmlUrl: Swift.String
        public var nodeId: Swift.String
        public var invitee: GitHub.NullableSimpleUser?
        public var inviter: GitHub.NullableSimpleUser?
        public var expired: Bool?

        public init(
            id: Int64,
            repository: GitHub.MinimalRepository,
            permissions: GitHub.RepositoryInvitation.Permissions,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: Swift.String,
            htmlUrl: Swift.String,
            nodeId: Swift.String,
            invitee: GitHub.NullableSimpleUser? = nil,
            inviter: GitHub.NullableSimpleUser? = nil,
            expired: Bool? = nil
        ) {
            self.id = id
            self.repository = repository
            self.permissions = permissions
            self.createdAt = createdAt
            self.url = url
            self.htmlUrl = htmlUrl
            self.nodeId = nodeId
            self.invitee = invitee
            self.inviter = inviter
            self.expired = expired
        }
    }
}

extension GitHub.RepositoryInvitation.Permissions {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            case "admin": .admin
            case "triage": .triage
            case "moderate": .moderate
            case "maintain": .maintain
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .admin: "admin"
        case .triage: "triage"
        case .moderate: "moderate"
        case .maintain: "maintain"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryInvitation {
    public enum Permissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case admin
        case triage
        case moderate
        case maintain
        case other(Swift.String)
    }
}
