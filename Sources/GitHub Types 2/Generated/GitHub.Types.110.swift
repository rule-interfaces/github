public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserIssueField: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var name: Swift.String
        public var dataType: GitHub.UserIssueField.DataType
        public var description: Swift.String?
        public var visibility: GitHub.UserIssueField.Visibility?
        public var options: [GitHub.UserIssueField.Options]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Int64,
            nodeId: Swift.String,
            name: Swift.String,
            dataType: GitHub.UserIssueField.DataType,
            description: Swift.String? = nil,
            visibility: GitHub.UserIssueField.Visibility? = nil,
            options: [GitHub.UserIssueField.Options]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.dataType = dataType
            self.description = description
            self.visibility = visibility
            self.options = options
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension GitHub.UserIssueField.DataType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "text": .text
            case "date": .date
            case "single_select": .singleSelect
            case "multi_select": .multiSelect
            case "number": .number
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .text: "text"
        case .date: "date"
        case .singleSelect: "single_select"
        case .multiSelect: "multi_select"
        case .number: "number"
        case .other(let value): value
        }
    }
}

extension GitHub.UserIssueField.Visibility {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "restricted": .restricted
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .restricted: "restricted"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension GitHub.UserIssueField.Options.Color {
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

extension GitHub.UserIssueField.Options {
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

extension GitHub.UserIssueField {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case date
        case singleSelect
        case multiSelect
        case number
        case other(Swift.String)
    }
}

extension GitHub.UserIssueField {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case restricted
        case all
        case other(Swift.String)
    }
}

extension GitHub.UserIssueField {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var description: Swift.String?
        public var color: GitHub.UserIssueField.Options.Color?
        public var priority: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Int64,
            name: Swift.String,
            description: Swift.String? = nil,
            color: GitHub.UserIssueField.Options.Color? = nil,
            priority: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.color = color
            self.priority = priority
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
