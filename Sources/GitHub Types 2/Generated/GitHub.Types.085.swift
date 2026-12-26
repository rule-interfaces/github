public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NullableMilestone: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var labelsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: Int64
        public var nodeId: Swift.String
        public var number: Int64
        public var state: GitHub.NullableMilestone.State
        public var title: Swift.String
        public var openIssues: Int64
        public var closedIssues: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: Swift.String?
        public var creator: GitHub.NullableSimpleUser?
        public var closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dueOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            labelsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: Int64,
            nodeId: Swift.String,
            number: Int64,
            state: GitHub.NullableMilestone.State,
            title: Swift.String,
            openIssues: Int64,
            closedIssues: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: Swift.String? = nil,
            creator: GitHub.NullableSimpleUser? = nil,
            closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dueOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.url = url
            self.htmlUrl = htmlUrl
            self.labelsUrl = labelsUrl
            self.id = id
            self.nodeId = nodeId
            self.number = number
            self.state = state
            self.title = title
            self.openIssues = openIssues
            self.closedIssues = closedIssues
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.creator = creator
            self.closedAt = closedAt
            self.dueOn = dueOn
        }
    }
}

extension GitHub.NullableMilestone.State {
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

extension GitHub.NullableMilestone {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case other(Swift.String)
    }
}
