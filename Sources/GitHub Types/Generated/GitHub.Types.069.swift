public import GitHub
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRulePullRequest: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRulePullRequest.TypeValue
        public var parameters: GitHub.RepositoryRulePullRequest.Parameters?

        public init(parameters: GitHub.RepositoryRulePullRequest.Parameters? = nil) {
            self.parameters = parameters
            self.type = .pullRequest
        }

        private init(type: GitHub.RepositoryRulePullRequest.TypeValue, parameters: GitHub.RepositoryRulePullRequest.Parameters?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension GitHub.RepositoryRulePullRequest.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRulePullRequest.Parameters.AllowedMergeMethods {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "merge": .merge
            case "squash": .squash
            case "rebase": .rebase
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .merge: "merge"
        case .squash: "squash"
        case .rebase: "rebase"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRulePullRequest.Parameters {
    public enum AllowedMergeMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merge
        case squash
        case rebase
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRulePullRequest {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pullRequest = "pull_request"
    }
}

extension GitHub.RepositoryRulePullRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var dismissStaleReviewsOnPush: Bool
        public var requireCodeOwnerReview: Bool
        public var requireLastPushApproval: Bool
        public var requiredApprovingReviewCount: Int64
        public var requiredReviewThreadResolution: Bool
        public var allowedMergeMethods: [GitHub.RepositoryRulePullRequest.Parameters.AllowedMergeMethods]?
        public var dismissalRestriction: GitHub.RepositoryRuleParamsDismissalRestriction?
        public var requireExtraApprovalForUnattributedChanges: Bool?
        public var requiredReviewers: [GitHub.RepositoryRuleParamsRequiredReviewerConfiguration]?

        public init(
            dismissStaleReviewsOnPush: Bool,
            requireCodeOwnerReview: Bool,
            requireLastPushApproval: Bool,
            requiredApprovingReviewCount: Int64,
            requiredReviewThreadResolution: Bool,
            allowedMergeMethods: [GitHub.RepositoryRulePullRequest.Parameters.AllowedMergeMethods]? = nil,
            dismissalRestriction: GitHub.RepositoryRuleParamsDismissalRestriction? = nil,
            requireExtraApprovalForUnattributedChanges: Bool? = nil,
            requiredReviewers: [GitHub.RepositoryRuleParamsRequiredReviewerConfiguration]? = nil
        ) {
            self.dismissStaleReviewsOnPush = dismissStaleReviewsOnPush
            self.requireCodeOwnerReview = requireCodeOwnerReview
            self.requireLastPushApproval = requireLastPushApproval
            self.requiredApprovingReviewCount = requiredApprovingReviewCount
            self.requiredReviewThreadResolution = requiredReviewThreadResolution
            self.allowedMergeMethods = allowedMergeMethods
            self.dismissalRestriction = dismissalRestriction
            self.requireExtraApprovalForUnattributedChanges = requireExtraApprovalForUnattributedChanges
            self.requiredReviewers = requiredReviewers
        }
    }
}
