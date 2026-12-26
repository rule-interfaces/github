public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleMaxFilePathLength: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleMaxFilePathLength.TypeValue
        public var parameters: GitHub.RepositoryRuleMaxFilePathLength.Parameters?

        public init(parameters: GitHub.RepositoryRuleMaxFilePathLength.Parameters? = nil) {
            self.parameters = parameters
            self.type = .maxFilePathLength
        }

        private init(type: GitHub.RepositoryRuleMaxFilePathLength.TypeValue, parameters: GitHub.RepositoryRuleMaxFilePathLength.Parameters?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension GitHub.RepositoryRuleMaxFilePathLength.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleMaxFilePathLength {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maxFilePathLength = "max_file_path_length"
    }
}

extension GitHub.RepositoryRuleMaxFilePathLength {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var maxFilePathLength: Int64

        public init(maxFilePathLength: Int64) {
            self.maxFilePathLength = maxFilePathLength
        }
    }
}
