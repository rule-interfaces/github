public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleParamsReviewer: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public let type: GitHub.RepositoryRuleParamsReviewer.TypeValue

        public init(id: Int64) {
            self.id = id
            self.type = .team
        }

        private init(id: Int64, type: GitHub.RepositoryRuleParamsReviewer.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension GitHub.RepositoryRuleParamsReviewer.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleParamsReviewer {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team = "Team"
    }
}
