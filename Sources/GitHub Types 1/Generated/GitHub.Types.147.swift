public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestMergeResult: Hashable, Sendable, JSON.Coded {
        public var sha: Swift.String
        public var merged: Bool
        public var message: Swift.String

        public init(sha: Swift.String, merged: Bool, message: Swift.String) {
            self.sha = sha
            self.merged = merged
            self.message = message
        }
    }
}
