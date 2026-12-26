public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunnerLabel: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var id: Int64?
        public var type: GitHub.RunnerLabel.TypeValue?

        public init(name: Swift.String, id: Int64? = nil, type: GitHub.RunnerLabel.TypeValue? = nil) {
            self.name = name
            self.id = id
            self.type = type
        }
    }
}

extension GitHub.RunnerLabel.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read-only": .readOnly
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .readOnly: "read-only"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension GitHub.RunnerLabel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case readOnly
        case custom
        case other(Swift.String)
    }
}
