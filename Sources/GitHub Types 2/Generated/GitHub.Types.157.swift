public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleParamsDismissalRestriction: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var allowedActors: [GitHub.RepositoryRuleParamsActor]?

        public init(enabled: Bool, allowedActors: [GitHub.RepositoryRuleParamsActor]? = nil) {
            self.enabled = enabled
            self.allowedActors = allowedActors
        }
    }
}
