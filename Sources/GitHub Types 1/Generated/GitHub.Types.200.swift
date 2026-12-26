public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleCreation: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleCreation.TypeValue

        public init() {
            self.type = .creation
        }

        private init(type: GitHub.RepositoryRuleCreation.TypeValue) {
            self.type = type
        }
    }
}

extension GitHub.RepositoryRuleCreation.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleCreation {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case creation
    }
}
