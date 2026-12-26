public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgRepoCustomPropertyValues: Hashable, Sendable, JSON.Coded {
        public var repositoryId: Int64
        public var repositoryName: Swift.String
        public var repositoryFullName: Swift.String
        public var properties: [GitHub.CustomPropertyValue]

        public init(repositoryId: Int64, repositoryName: Swift.String, repositoryFullName: Swift.String, properties: [GitHub.CustomPropertyValue]) {
            self.repositoryId = repositoryId
            self.repositoryName = repositoryName
            self.repositoryFullName = repositoryFullName
            self.properties = properties
        }
    }
}
