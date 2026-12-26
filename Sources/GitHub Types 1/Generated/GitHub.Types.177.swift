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
    public struct DependabotAlertDismissalRequestSimple: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var status: GitHub.DependabotAlertDismissalRequestSimple.Status?
        public var requester: GitHub.DependabotAlertDismissalRequestSimple.Requester?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            id: Int64? = nil,
            status: GitHub.DependabotAlertDismissalRequestSimple.Status? = nil,
            requester: GitHub.DependabotAlertDismissalRequestSimple.Requester? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.id = id
            self.status = status
            self.requester = requester
            self.createdAt = createdAt
            self.url = url
        }
    }
}

extension GitHub.DependabotAlertDismissalRequestSimple.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "approved": .approved
            case "rejected": .rejected
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .pending: "pending"
        case .approved: "approved"
        case .rejected: "rejected"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension GitHub.DependabotAlertDismissalRequestSimple {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case rejected
        case cancelled
        case other(Swift.String)
    }
}

extension GitHub.DependabotAlertDismissalRequestSimple {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requester: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var login: Swift.String?

        public init(id: Int64? = nil, login: Swift.String? = nil) {
            self.id = id
            self.login = login
        }
    }
}
