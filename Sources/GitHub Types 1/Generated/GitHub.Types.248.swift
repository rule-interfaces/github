public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleParamsWorkflowFileReference: Hashable, Sendable, JSON.Coded {
        public var path: Swift.String
        public var repositoryId: Int64
        public var ref: Swift.String?
        public var sha: Swift.String?

        public init(path: Swift.String, repositoryId: Int64, ref: Swift.String? = nil, sha: Swift.String? = nil) {
            self.path = path
            self.repositoryId = repositoryId
            self.ref = ref
            self.sha = sha
        }
    }
}
