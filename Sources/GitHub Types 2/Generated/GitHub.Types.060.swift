public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentApprovals: Hashable, Sendable, JSON.Coded {
        public var environments: [GitHub.EnvironmentApprovals.Environments]
        public var state: GitHub.EnvironmentApprovals.State
        public var user: GitHub.SimpleUser
        public var comment: Swift.String

        public init(environments: [GitHub.EnvironmentApprovals.Environments], state: GitHub.EnvironmentApprovals.State, user: GitHub.SimpleUser, comment: Swift.String) {
            self.environments = environments
            self.state = state
            self.user = user
            self.comment = comment
        }
    }
}

extension GitHub.EnvironmentApprovals.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension GitHub.EnvironmentApprovals {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Environments: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var nodeId: Swift.String?
        public var name: Swift.String?
        public var url: Swift.String?
        public var htmlUrl: Swift.String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Int64? = nil,
            nodeId: Swift.String? = nil,
            name: Swift.String? = nil,
            url: Swift.String? = nil,
            htmlUrl: Swift.String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.url = url
            self.htmlUrl = htmlUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension GitHub.EnvironmentApprovals {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case pending
        case other(Swift.String)
    }
}
