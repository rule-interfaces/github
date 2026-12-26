public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueFieldValue: Hashable, Sendable, JSON.Coded {
        public var issueFieldId: Int64
        public var nodeId: Swift.String
        public var dataType: GitHub.IssueFieldValue.DataType
        public var issueFieldName: Swift.String?
        public var value: GitHub.IssueFieldValue.Value?
        public var singleSelectOption: GitHub.IssueFieldValue.SingleSelectOption?
        public var multiSelectOptions: [GitHub.IssueFieldValue.MultiSelectOptions]?

        public init(
            issueFieldId: Int64,
            nodeId: Swift.String,
            dataType: GitHub.IssueFieldValue.DataType,
            issueFieldName: Swift.String? = nil,
            value: GitHub.IssueFieldValue.Value? = nil,
            singleSelectOption: GitHub.IssueFieldValue.SingleSelectOption? = nil,
            multiSelectOptions: [GitHub.IssueFieldValue.MultiSelectOptions]? = nil
        ) {
            self.issueFieldId = issueFieldId
            self.nodeId = nodeId
            self.dataType = dataType
            self.issueFieldName = issueFieldName
            self.value = value
            self.singleSelectOption = singleSelectOption
            self.multiSelectOptions = multiSelectOptions
        }
    }
}

extension GitHub.IssueFieldValue.DataType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "text": .text
            case "single_select": .singleSelect
            case "multi_select": .multiSelect
            case "number": .number
            case "date": .date
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .text: "text"
        case .singleSelect: "single_select"
        case .multiSelect: "multi_select"
        case .number: "number"
        case .date: "date"
        case .other(let value): value
        }
    }
}

extension GitHub.IssueFieldValue.Value {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .number(try Double.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.IssueFieldValue {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case singleSelect
        case multiSelect
        case number
        case date
        case other(Swift.String)
    }
}

extension GitHub.IssueFieldValue {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case number(Double)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension GitHub.IssueFieldValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleSelectOption: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var color: Swift.String

        public init(id: Int64, name: Swift.String, color: Swift.String) {
            self.id = id
            self.name = name
            self.color = color
        }
    }
}

extension GitHub.IssueFieldValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiSelectOptions: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var color: Swift.String

        public init(id: Int64, name: Swift.String, color: Swift.String) {
            self.id = id
            self.name = name
            self.color = color
        }
    }
}
