public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryExternalPropertyPayload: Hashable, Sendable, JSON.Coded {
        public var repositoryName: Swift.String
        public var value: Swift.String?

        public init(repositoryName: Swift.String, value: Swift.String? = nil) {
            self.repositoryName = repositoryName
            self.value = value
        }
    }
}
