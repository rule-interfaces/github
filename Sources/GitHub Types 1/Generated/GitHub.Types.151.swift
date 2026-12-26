public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRulesetConditions: Hashable, Sendable, JSON.Coded {
        public var refName: GitHub.RepositoryRulesetConditions.RefName?

        public init(refName: GitHub.RepositoryRulesetConditions.RefName? = nil) {
            self.refName = refName
        }
    }
}

extension GitHub.RepositoryRulesetConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefName: Hashable, Sendable, JSON.Coded {
        public var include: [Swift.String]?
        public var exclude: [Swift.String]?

        public init(include: [Swift.String]? = nil, exclude: [Swift.String]? = nil) {
            self.include = include
            self.exclude = exclude
        }
    }
}
