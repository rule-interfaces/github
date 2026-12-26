public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleCopilotCodeReview: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleCopilotCodeReview.TypeValue
        public var parameters: GitHub.RepositoryRuleCopilotCodeReview.Parameters?

        public init(parameters: GitHub.RepositoryRuleCopilotCodeReview.Parameters? = nil) {
            self.parameters = parameters
            self.type = .copilotCodeReview
        }

        private init(type: GitHub.RepositoryRuleCopilotCodeReview.TypeValue, parameters: GitHub.RepositoryRuleCopilotCodeReview.Parameters?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension GitHub.RepositoryRuleCopilotCodeReview.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleCopilotCodeReview {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case copilotCodeReview = "copilot_code_review"
    }
}

extension GitHub.RepositoryRuleCopilotCodeReview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var reviewDraftPullRequests: Bool?
        public var reviewOnPush: Bool?

        public init(reviewDraftPullRequests: Bool? = nil, reviewOnPush: Bool? = nil) {
            self.reviewDraftPullRequests = reviewDraftPullRequests
            self.reviewOnPush = reviewOnPush
        }
    }
}
