public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workflow: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var name: Swift.String
        public var path: Swift.String
        public var state: GitHub.Workflow.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: Swift.String
        public var htmlUrl: Swift.String
        public var badgeUrl: Swift.String
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Int64,
            nodeId: Swift.String,
            name: Swift.String,
            path: Swift.String,
            state: GitHub.Workflow.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: Swift.String,
            htmlUrl: Swift.String,
            badgeUrl: Swift.String,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.path = path
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.url = url
            self.htmlUrl = htmlUrl
            self.badgeUrl = badgeUrl
            self.deletedAt = deletedAt
        }
    }
}

extension GitHub.Workflow.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "active": .active
            case "deleted": .deleted
            case "disabled_fork": .disabledFork
            case "disabled_inactivity": .disabledInactivity
            case "disabled_manually": .disabledManually
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .active: "active"
        case .deleted: "deleted"
        case .disabledFork: "disabled_fork"
        case .disabledInactivity: "disabled_inactivity"
        case .disabledManually: "disabled_manually"
        case .other(let value): value
        }
    }
}

extension GitHub.Workflow {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deleted
        case disabledFork
        case disabledInactivity
        case disabledManually
        case other(Swift.String)
    }
}
