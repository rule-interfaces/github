public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPropertyValue: Hashable, Sendable, JSON.Coded {
        public var propertyName: Swift.String
        public var value: GitHub.CustomPropertyValue.Value?

        public init(propertyName: Swift.String, value: GitHub.CustomPropertyValue.Value? = nil) {
            self.propertyName = propertyName
            self.value = value
        }
    }
}

extension GitHub.CustomPropertyValue.Value {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Swift.String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .list(let value): try JSON.Array(Swift.String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.CustomPropertyValue {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case list([Swift.String])
        case other(JSON)
    }
}
