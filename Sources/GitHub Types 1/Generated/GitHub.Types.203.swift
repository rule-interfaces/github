public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleRequiredLinearHistory: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleRequiredLinearHistory.TypeValue

        public init() {
            self.type = .requiredLinearHistory
        }

        private init(type: GitHub.RepositoryRuleRequiredLinearHistory.TypeValue) {
            self.type = type
        }
    }
}

extension GitHub.RepositoryRuleRequiredLinearHistory.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleRequiredLinearHistory {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requiredLinearHistory = "required_linear_history"
    }
}
