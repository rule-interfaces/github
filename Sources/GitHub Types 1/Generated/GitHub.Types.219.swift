public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferencedWorkflow: Hashable, Sendable, JSON.Coded {
        public var path: Swift.String
        public var sha: Swift.String
        public var ref: Swift.String?

        public init(path: Swift.String, sha: Swift.String, ref: Swift.String? = nil) {
            self.path = path
            self.sha = sha
            self.ref = ref
        }
    }
}
