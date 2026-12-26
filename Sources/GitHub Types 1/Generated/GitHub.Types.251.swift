public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleCodeQuality: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleCodeQuality.TypeValue
        public var parameters: GitHub.RepositoryRuleCodeQuality.Parameters?

        public init(parameters: GitHub.RepositoryRuleCodeQuality.Parameters? = nil) {
            self.parameters = parameters
            self.type = .codeQuality
        }

        private init(type: GitHub.RepositoryRuleCodeQuality.TypeValue, parameters: GitHub.RepositoryRuleCodeQuality.Parameters?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension GitHub.RepositoryRuleCodeQuality.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleCodeQuality.Parameters.Severity {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "errors": .errors
            case "warnings": .warnings
            case "notes": .notes
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .errors: "errors"
        case .warnings: "warnings"
        case .notes: "notes"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleCodeQuality.Parameters {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case errors
        case warnings
        case notes
        case all
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleCodeQuality {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeQuality = "code_quality"
    }
}

extension GitHub.RepositoryRuleCodeQuality {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var severity: GitHub.RepositoryRuleCodeQuality.Parameters.Severity

        public init(severity: GitHub.RepositoryRuleCodeQuality.Parameters.Severity) {
            self.severity = severity
        }
    }
}
