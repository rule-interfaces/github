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
    public struct ProjectsV2: Hashable, Sendable, JSON.Coded {
        public var id: Double
        public var nodeId: Swift.String
        public var owner: GitHub.SimpleUser
        public var creator: GitHub.SimpleUser
        public var title: Swift.String
        public var `public`: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var number: Int64
        public var description: Swift.String?
        public var closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var shortDescription: Swift.String?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedBy: GitHub.NullableSimpleUser?
        public var state: GitHub.ProjectsV2.State?
        public var latestStatusUpdate: GitHub.NullableProjectsV2StatusUpdate?
        public var isTemplate: Bool?

        public init(
            id: Double,
            nodeId: Swift.String,
            owner: GitHub.SimpleUser,
            creator: GitHub.SimpleUser,
            title: Swift.String,
            public: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            number: Int64,
            description: Swift.String? = nil,
            closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shortDescription: Swift.String? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedBy: GitHub.NullableSimpleUser? = nil,
            state: GitHub.ProjectsV2.State? = nil,
            latestStatusUpdate: GitHub.NullableProjectsV2StatusUpdate? = nil,
            isTemplate: Bool? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.owner = owner
            self.creator = creator
            self.title = title
            self.`public` = `public`
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.number = number
            self.description = description
            self.closedAt = closedAt
            self.shortDescription = shortDescription
            self.deletedAt = deletedAt
            self.deletedBy = deletedBy
            self.state = state
            self.latestStatusUpdate = latestStatusUpdate
            self.isTemplate = isTemplate
        }
    }
}

extension GitHub.ProjectsV2.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "open": .open
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .open: "open"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension GitHub.ProjectsV2 {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case other(Swift.String)
    }
}
