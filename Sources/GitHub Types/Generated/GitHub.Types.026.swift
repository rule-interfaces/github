public import Coder
public import GitHub
public import GitHub_Types_2
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtectedBranchPullRequestReview: Hashable, Sendable, JSON.Coded {
        public var dismissStaleReviews: Bool
        public var requireCodeOwnerReviews: Bool
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var dismissalRestrictions: GitHub.ProtectedBranchPullRequestReview.DismissalRestrictions?
        public var bypassPullRequestAllowances: GitHub.ProtectedBranchPullRequestReview.BypassPullRequestAllowances?
        public var requiredApprovingReviewCount: Int64?
        public var requireLastPushApproval: Bool?

        public init(
            dismissStaleReviews: Bool,
            requireCodeOwnerReviews: Bool,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            dismissalRestrictions: GitHub.ProtectedBranchPullRequestReview.DismissalRestrictions? = nil,
            bypassPullRequestAllowances: GitHub.ProtectedBranchPullRequestReview.BypassPullRequestAllowances? = nil,
            requiredApprovingReviewCount: Int64? = nil,
            requireLastPushApproval: Bool? = nil
        ) {
            self.dismissStaleReviews = dismissStaleReviews
            self.requireCodeOwnerReviews = requireCodeOwnerReviews
            self.url = url
            self.dismissalRestrictions = dismissalRestrictions
            self.bypassPullRequestAllowances = bypassPullRequestAllowances
            self.requiredApprovingReviewCount = requiredApprovingReviewCount
            self.requireLastPushApproval = requireLastPushApproval
        }
    }
}

extension GitHub.ProtectedBranchPullRequestReview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DismissalRestrictions: Hashable, Sendable, JSON.Coded {
        public var users: [GitHub.SimpleUser]?
        public var teams: [GitHub.Team]?
        public var apps: [GitHub.Integration?]?
        public var url: Swift.String?
        public var usersUrl: Swift.String?
        public var teamsUrl: Swift.String?

        public init(
            users: [GitHub.SimpleUser]? = nil,
            teams: [GitHub.Team]? = nil,
            apps: [GitHub.Integration?]? = nil,
            url: Swift.String? = nil,
            usersUrl: Swift.String? = nil,
            teamsUrl: Swift.String? = nil
        ) {
            self.users = users
            self.teams = teams
            self.apps = apps
            self.url = url
            self.usersUrl = usersUrl
            self.teamsUrl = teamsUrl
        }
    }
}

extension GitHub.ProtectedBranchPullRequestReview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BypassPullRequestAllowances: Hashable, Sendable, JSON.Coded {
        public var users: [GitHub.SimpleUser]?
        public var teams: [GitHub.Team]?
        public var apps: [GitHub.Integration?]?

        public init(users: [GitHub.SimpleUser]? = nil, teams: [GitHub.Team]? = nil, apps: [GitHub.Integration?]? = nil) {
            self.users = users
            self.teams = teams
            self.apps = apps
        }
    }
}
