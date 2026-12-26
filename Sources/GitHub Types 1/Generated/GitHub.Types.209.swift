public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleCommitterEmailPattern: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleCommitterEmailPattern.TypeValue
        public var parameters: GitHub.RepositoryRuleCommitterEmailPattern.Parameters?

        public init(parameters: GitHub.RepositoryRuleCommitterEmailPattern.Parameters? = nil) {
            self.parameters = parameters
            self.type = .committerEmailPattern
        }

        private init(type: GitHub.RepositoryRuleCommitterEmailPattern.TypeValue, parameters: GitHub.RepositoryRuleCommitterEmailPattern.Parameters?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension GitHub.RepositoryRuleCommitterEmailPattern.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleCommitterEmailPattern.Parameters.Operator {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "starts_with": .startsWith
            case "ends_with": .endsWith
            case "contains": .contains
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .startsWith: "starts_with"
        case .endsWith: "ends_with"
        case .contains: "contains"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleCommitterEmailPattern.Parameters {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case startsWith
        case endsWith
        case contains
        case regex
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleCommitterEmailPattern {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case committerEmailPattern = "committer_email_pattern"
    }
}

extension GitHub.RepositoryRuleCommitterEmailPattern {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var `operator`: GitHub.RepositoryRuleCommitterEmailPattern.Parameters.Operator
        public var pattern: Swift.String
        public var name: Swift.String?
        public var negate: Bool?

        public init(operator: GitHub.RepositoryRuleCommitterEmailPattern.Parameters.Operator, pattern: Swift.String, name: Swift.String? = nil, negate: Bool? = nil) {
            self.`operator` = `operator`
            self.pattern = pattern
            self.name = name
            self.negate = negate
        }
    }
}
