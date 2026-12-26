public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleParamsRequiredReviewerConfiguration: Hashable, Sendable, JSON.Coded {
        public var filePatterns: [Swift.String]
        public var minimumApprovals: Int64
        public var reviewer: GitHub.RepositoryRuleParamsReviewer

        public init(filePatterns: [Swift.String], minimumApprovals: Int64, reviewer: GitHub.RepositoryRuleParamsReviewer) {
            self.filePatterns = filePatterns
            self.minimumApprovals = minimumApprovals
            self.reviewer = reviewer
        }
    }
}
