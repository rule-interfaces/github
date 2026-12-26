public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAutofixCommitsResponse: Hashable, Sendable, JSON.Coded {
        public var targetRef: Swift.String?
        public var sha: Swift.String?

        public init(targetRef: Swift.String? = nil, sha: Swift.String? = nil) {
            self.targetRef = targetRef
            self.sha = sha
        }
    }
}
