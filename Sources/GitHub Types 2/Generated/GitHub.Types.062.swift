public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReviewCustomGatesCommentRequired: Hashable, Sendable, JSON.Coded {
        public var environmentName: Swift.String
        public var comment: Swift.String

        public init(environmentName: Swift.String, comment: Swift.String) {
            self.environmentName = environmentName
            self.comment = comment
        }
    }
}
