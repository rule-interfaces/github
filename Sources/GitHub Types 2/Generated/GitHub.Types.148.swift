public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningVariantAnalysisSkippedRepoGroup: Hashable, Sendable, JSON.Coded {
        public var repositoryCount: Int64
        public var repositories: [GitHub.CodeScanningVariantAnalysisRepository]

        public init(repositoryCount: Int64, repositories: [GitHub.CodeScanningVariantAnalysisRepository]) {
            self.repositoryCount = repositoryCount
            self.repositories = repositories
        }
    }
}
