public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleUpdate: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleUpdate.TypeValue
        public var parameters: GitHub.RepositoryRuleUpdate.Parameters?

        public init(parameters: GitHub.RepositoryRuleUpdate.Parameters? = nil) {
            self.parameters = parameters
            self.type = .update
        }

        private init(type: GitHub.RepositoryRuleUpdate.TypeValue, parameters: GitHub.RepositoryRuleUpdate.Parameters?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension GitHub.RepositoryRuleUpdate.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleUpdate {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case update
    }
}

extension GitHub.RepositoryRuleUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var updateAllowsFetchAndMerge: Bool

        public init(updateAllowsFetchAndMerge: Bool) {
            self.updateAllowsFetchAndMerge = updateAllowsFetchAndMerge
        }
    }
}
