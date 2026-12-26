public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleRequiredSignatures: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleRequiredSignatures.TypeValue

        public init() {
            self.type = .requiredSignatures
        }

        private init(type: GitHub.RepositoryRuleRequiredSignatures.TypeValue) {
            self.type = type
        }
    }
}

extension GitHub.RepositoryRuleRequiredSignatures.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleRequiredSignatures {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requiredSignatures = "required_signatures"
    }
}
