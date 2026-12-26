public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NullableProjectsV2StatusUpdate: Hashable, Sendable, JSON.Coded {
        public var id: Double
        public var nodeId: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var projectNodeId: Swift.String?
        public var creator: GitHub.SimpleUser?
        public var status: GitHub.NullableProjectsV2StatusUpdate.Status?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var targetDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var body: Swift.String?

        public init(
            id: Double,
            nodeId: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            projectNodeId: Swift.String? = nil,
            creator: GitHub.SimpleUser? = nil,
            status: GitHub.NullableProjectsV2StatusUpdate.Status? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            targetDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            body: Swift.String? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.projectNodeId = projectNodeId
            self.creator = creator
            self.status = status
            self.startDate = startDate
            self.targetDate = targetDate
            self.body = body
        }
    }
}

extension GitHub.NullableProjectsV2StatusUpdate.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "INACTIVE": .inactive
            case "ON_TRACK": .onTrack
            case "AT_RISK": .atRisk
            case "OFF_TRACK": .offTrack
            case "COMPLETE": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .inactive: "INACTIVE"
        case .onTrack: "ON_TRACK"
        case .atRisk: "AT_RISK"
        case .offTrack: "OFF_TRACK"
        case .complete: "COMPLETE"
        case .other(let value): value
        }
    }
}

extension GitHub.NullableProjectsV2StatusUpdate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inactive
        case onTrack
        case atRisk
        case offTrack
        case complete
        case other(Swift.String)
    }
}
