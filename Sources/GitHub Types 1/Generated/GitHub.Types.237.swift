public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NullableIssueCommentMinimized: Hashable, Sendable, JSON.Coded {
        public var reason: Swift.String?

        public init(reason: Swift.String? = nil) {
            self.reason = reason
        }
    }
}
