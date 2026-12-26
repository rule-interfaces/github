public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Manifest: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var file: GitHub.Manifest.File?
        public var metadata: [Swift.String: GitHub.Manifest.Metadata]?
        public var resolved: [Swift.String: GitHub.Dependency]?

        public init(name: Swift.String, file: GitHub.Manifest.File? = nil, metadata: [Swift.String: GitHub.Manifest.Metadata]? = nil, resolved: [Swift.String: GitHub.Dependency]? = nil) {
            self.name = name
            self.file = file
            self.metadata = metadata
            self.resolved = resolved
        }
    }
}

extension GitHub.Manifest.Metadata {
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

extension GitHub.Manifest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public var sourceLocation: Swift.String?

        public init(sourceLocation: Swift.String? = nil) {
            self.sourceLocation = sourceLocation
        }
    }
}

extension GitHub.Manifest {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}
