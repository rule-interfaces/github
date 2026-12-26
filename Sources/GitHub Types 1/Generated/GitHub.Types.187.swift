public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRulesetConditionsRepositoryPropertySpec: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var propertyValues: [Swift.String]
        public var source: GitHub.RepositoryRulesetConditionsRepositoryPropertySpec.Source?

        public init(name: Swift.String, propertyValues: [Swift.String], source: GitHub.RepositoryRulesetConditionsRepositoryPropertySpec.Source? = nil) {
            self.name = name
            self.propertyValues = propertyValues
            self.source = source
        }
    }
}

extension GitHub.RepositoryRulesetConditionsRepositoryPropertySpec.Source {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .custom: "custom"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRulesetConditionsRepositoryPropertySpec {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case system
        case other(Swift.String)
    }
}
