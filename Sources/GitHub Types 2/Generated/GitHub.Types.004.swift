public import GitHub
public import GitHub_Types_1
public import JSON

extension GitHub {
    public enum WebhookConfigInsecureSsl: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension GitHub.WebhookConfigInsecureSsl {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
