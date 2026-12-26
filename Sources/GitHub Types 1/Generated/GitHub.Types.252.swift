public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleCodeCoverage: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleCodeCoverage.TypeValue
        public var parameters: GitHub.RepositoryRuleCodeCoverage.Parameters?

        public init(parameters: GitHub.RepositoryRuleCodeCoverage.Parameters? = nil) {
            self.parameters = parameters
            self.type = .codeCoverage
        }

        private init(type: GitHub.RepositoryRuleCodeCoverage.TypeValue, parameters: GitHub.RepositoryRuleCodeCoverage.Parameters?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension GitHub.RepositoryRuleCodeCoverage.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleCodeCoverage {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeCoverage = "code_coverage"
    }
}

extension GitHub.RepositoryRuleCodeCoverage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var maxCoverageDrop: Double?
        public var minimumCoverage: Double?

        public init(maxCoverageDrop: Double? = nil, minimumCoverage: Double? = nil) {
            self.maxCoverageDrop = maxCoverageDrop
            self.minimumCoverage = minimumCoverage
        }
    }
}
