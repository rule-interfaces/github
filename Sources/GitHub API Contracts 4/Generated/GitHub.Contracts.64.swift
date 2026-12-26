public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts4.Repos.Branches.Protection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RequiredPullRequestReviews: RequiredPullRequestReviews.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String, branch: Swift.String) async throws(GitHub.Failure) -> GitHub.ProtectedBranchPullRequestReview
            func update(
                owner: Swift.String,
                repo: Swift.String,
                branch: Swift.String,
                _ request: GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.ProtectedBranchPullRequestReview
            func delete(owner: Swift.String, repo: Swift.String, branch: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews: HTTP.Interface {}

extension GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 2)
        "protection/required_pull_request_reviews"
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 2)
        "protection/required_pull_request_reviews"
        HTTP.Body.json(GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Request.Update.self)
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 2)
        "protection/required_pull_request_reviews"
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews {
    public enum Request {}
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var dismissalRestrictions: GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Request.Update.DismissalRestrictions?
        public var dismissStaleReviews: Bool?
        public var requireCodeOwnerReviews: Bool?
        public var requiredApprovingReviewCount: Int64?
        public var requireLastPushApproval: Bool?
        public var bypassPullRequestAllowances: GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Request.Update.BypassPullRequestAllowances?

        public init(
            dismissalRestrictions: GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Request.Update.DismissalRestrictions? = nil,
            dismissStaleReviews: Bool? = nil,
            requireCodeOwnerReviews: Bool? = nil,
            requiredApprovingReviewCount: Int64? = nil,
            requireLastPushApproval: Bool? = nil,
            bypassPullRequestAllowances: GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Request.Update.BypassPullRequestAllowances? = nil
        ) {
            self.dismissalRestrictions = dismissalRestrictions
            self.dismissStaleReviews = dismissStaleReviews
            self.requireCodeOwnerReviews = requireCodeOwnerReviews
            self.requiredApprovingReviewCount = requiredApprovingReviewCount
            self.requireLastPushApproval = requireLastPushApproval
            self.bypassPullRequestAllowances = bypassPullRequestAllowances
        }
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DismissalRestrictions: Hashable, Sendable, JSON.Coded {
        public var users: [Swift.String]?
        public var teams: [Swift.String]?
        public var apps: [Swift.String]?

        public init(users: [Swift.String]? = nil, teams: [Swift.String]? = nil, apps: [Swift.String]? = nil) {
            self.users = users
            self.teams = teams
            self.apps = apps
        }
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BypassPullRequestAllowances: Hashable, Sendable, JSON.Coded {
        public var users: [Swift.String]?
        public var teams: [Swift.String]?
        public var apps: [Swift.String]?

        public init(users: [Swift.String]? = nil, teams: [Swift.String]? = nil, apps: [Swift.String]? = nil) {
            self.users = users
            self.teams = teams
            self.apps = apps
        }
    }
}
