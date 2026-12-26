public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleMaxFileSize: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleMaxFileSize.TypeValue
        public var parameters: GitHub.RepositoryRuleMaxFileSize.Parameters?

        public init(parameters: GitHub.RepositoryRuleMaxFileSize.Parameters? = nil) {
            self.parameters = parameters
            self.type = .maxFileSize
        }

        private init(type: GitHub.RepositoryRuleMaxFileSize.TypeValue, parameters: GitHub.RepositoryRuleMaxFileSize.Parameters?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension GitHub.RepositoryRuleMaxFileSize.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleMaxFileSize {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maxFileSize = "max_file_size"
    }
}

extension GitHub.RepositoryRuleMaxFileSize {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var maxFileSize: Int64
        public var ignoredFilePaths: [Swift.String]?

        public init(maxFileSize: Int64, ignoredFilePaths: [Swift.String]? = nil) {
            self.maxFileSize = maxFileSize
            self.ignoredFilePaths = ignoredFilePaths
        }
    }
}
