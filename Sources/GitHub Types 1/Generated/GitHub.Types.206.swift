public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleNonFastForward: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleNonFastForward.TypeValue

        public init() {
            self.type = .nonFastForward
        }

        private init(type: GitHub.RepositoryRuleNonFastForward.TypeValue) {
            self.type = type
        }
    }
}

extension GitHub.RepositoryRuleNonFastForward.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleNonFastForward {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nonFastForward = "non_fast_forward"
    }
}
