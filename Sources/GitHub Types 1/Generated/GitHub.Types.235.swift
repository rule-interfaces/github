public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dependency: Hashable, Sendable, JSON.Coded {
        public var packageUrl: Swift.String?
        public var metadata: [Swift.String: GitHub.Dependency.Metadata]?
        public var relationship: GitHub.Dependency.Relationship?
        public var scope: GitHub.Dependency.Scope?
        public var dependencies: [Swift.String]?

        public init(
            packageUrl: Swift.String? = nil,
            metadata: [Swift.String: GitHub.Dependency.Metadata]? = nil,
            relationship: GitHub.Dependency.Relationship? = nil,
            scope: GitHub.Dependency.Scope? = nil,
            dependencies: [Swift.String]? = nil
        ) {
            self.packageUrl = packageUrl
            self.metadata = metadata
            self.relationship = relationship
            self.scope = scope
            self.dependencies = dependencies
        }
    }
}

extension GitHub.Dependency.Metadata {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.Dependency.Relationship {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "indirect": .indirect
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .direct: "direct"
        case .indirect: "indirect"
        case .other(let value): value
        }
    }
}

extension GitHub.Dependency.Scope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "runtime": .runtime
            case "development": .development
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .runtime: "runtime"
        case .development: "development"
        case .other(let value): value
        }
    }
}

extension GitHub.Dependency {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension GitHub.Dependency {
    public enum Relationship: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case indirect
        case other(Swift.String)
    }
}

extension GitHub.Dependency {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case runtime
        case development
        case other(Swift.String)
    }
}
