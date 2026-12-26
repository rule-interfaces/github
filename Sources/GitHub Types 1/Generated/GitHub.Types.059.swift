public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueType: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var name: Swift.String
        public var description: Swift.String?
        public var color: GitHub.IssueType.Color?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isEnabled: Bool?

        public init(
            id: Int64,
            nodeId: Swift.String,
            name: Swift.String,
            description: Swift.String? = nil,
            color: GitHub.IssueType.Color? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isEnabled: Bool? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.description = description
            self.color = color
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.isEnabled = isEnabled
        }
    }
}

extension GitHub.IssueType.Color {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "gray": .gray
            case "blue": .blue
            case "green": .green
            case "yellow": .yellow
            case "orange": .orange
            case "red": .red
            case "pink": .pink
            case "purple": .purple
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .gray: "gray"
        case .blue: "blue"
        case .green: "green"
        case .yellow: "yellow"
        case .orange: "orange"
        case .red: "red"
        case .pink: "pink"
        case .purple: "purple"
        case .other(let value): value
        }
    }
}

extension GitHub.IssueType {
    public enum Color: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gray
        case blue
        case green
        case yellow
        case orange
        case red
        case pink
        case purple
        case other(Swift.String)
    }
}
