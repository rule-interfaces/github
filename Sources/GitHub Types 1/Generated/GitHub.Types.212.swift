public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleFilePathRestriction: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleFilePathRestriction.TypeValue
        public var parameters: GitHub.RepositoryRuleFilePathRestriction.Parameters?

        public init(parameters: GitHub.RepositoryRuleFilePathRestriction.Parameters? = nil) {
            self.parameters = parameters
            self.type = .filePathRestriction
        }

        private init(type: GitHub.RepositoryRuleFilePathRestriction.TypeValue, parameters: GitHub.RepositoryRuleFilePathRestriction.Parameters?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension GitHub.RepositoryRuleFilePathRestriction.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleFilePathRestriction {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filePathRestriction = "file_path_restriction"
    }
}

extension GitHub.RepositoryRuleFilePathRestriction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var restrictedFilePaths: [Swift.String]
        public var ignoredFilePaths: [Swift.String]?

        public init(restrictedFilePaths: [Swift.String], ignoredFilePaths: [Swift.String]? = nil) {
            self.restrictedFilePaths = restrictedFilePaths
            self.ignoredFilePaths = ignoredFilePaths
        }
    }
}
