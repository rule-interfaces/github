public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleFileExtensionRestriction: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleFileExtensionRestriction.TypeValue
        public var parameters: GitHub.RepositoryRuleFileExtensionRestriction.Parameters?

        public init(parameters: GitHub.RepositoryRuleFileExtensionRestriction.Parameters? = nil) {
            self.parameters = parameters
            self.type = .fileExtensionRestriction
        }

        private init(type: GitHub.RepositoryRuleFileExtensionRestriction.TypeValue, parameters: GitHub.RepositoryRuleFileExtensionRestriction.Parameters?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension GitHub.RepositoryRuleFileExtensionRestriction.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleFileExtensionRestriction {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileExtensionRestriction = "file_extension_restriction"
    }
}

extension GitHub.RepositoryRuleFileExtensionRestriction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var restrictedFileExtensions: [Swift.String]

        public init(restrictedFileExtensions: [Swift.String]) {
            self.restrictedFileExtensions = restrictedFileExtensions
        }
    }
}
