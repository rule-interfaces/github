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

extension GitHubContracts4.Repos.Branches {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Protection: Protection.Interface, Sendable {
        public protocol Interface {
            var enforceAdmins: GitHubContracts4.Repos.Branches.Protection.EnforceAdmins { get }
            var requiredPullRequestReviews: GitHubContracts4.Repos.Branches.Protection.RequiredPullRequestReviews { get }
            var requiredSignatures: GitHubContracts4.Repos.Branches.Protection.RequiredSignatures { get }
            var requiredStatusChecks: GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks { get }
            var restrictions: GitHubContracts4.Repos.Branches.Protection.Restrictions { get }
            func get(owner: Swift.String, repo: Swift.String, branch: Swift.String) async throws(GitHub.Failure) -> GitHub.BranchProtection
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                branch: Swift.String,
                _ request: GitHubContracts4.Repos.Branches.Protection.Request.Replace
            ) async throws(GitHub.Failure) -> GitHub.ProtectedBranch
            func delete(owner: Swift.String, repo: Swift.String, branch: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Branches.Protection: HTTP.Interface {}

extension GitHubContracts4.Repos.Branches.Protection.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 1)
        "protection"
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 1)
        "protection"
        HTTP.Body.json(GitHubContracts4.Repos.Branches.Protection.Request.Replace.self)
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 1)
        "protection"
    }
}

extension GitHubContracts4.Repos.Branches.Protection {
    public enum Request {}
}

extension GitHubContracts4.Repos.Branches.Protection.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var requiredStatusChecks: GitHubContracts4.Repos.Branches.Protection.Request.Replace.RequiredStatusChecks?
        public var enforceAdmins: Bool?
        public var requiredPullRequestReviews: GitHubContracts4.Repos.Branches.Protection.Request.Replace.RequiredPullRequestReviews?
        public var restrictions: GitHubContracts4.Repos.Branches.Protection.Request.Replace.Restrictions?
        public var requiredLinearHistory: Bool?
        public var allowForcePushes: Bool?
        public var allowDeletions: Bool?
        public var blockCreations: Bool?
        public var requiredConversationResolution: Bool?
        public var lockBranch: Bool?
        public var allowForkSyncing: Bool?

        public init(
            requiredStatusChecks: GitHubContracts4.Repos.Branches.Protection.Request.Replace.RequiredStatusChecks? = nil,
            enforceAdmins: Bool? = nil,
            requiredPullRequestReviews: GitHubContracts4.Repos.Branches.Protection.Request.Replace.RequiredPullRequestReviews? = nil,
            restrictions: GitHubContracts4.Repos.Branches.Protection.Request.Replace.Restrictions? = nil,
            requiredLinearHistory: Bool? = nil,
            allowForcePushes: Bool? = nil,
            allowDeletions: Bool? = nil,
            blockCreations: Bool? = nil,
            requiredConversationResolution: Bool? = nil,
            lockBranch: Bool? = nil,
            allowForkSyncing: Bool? = nil
        ) {
            self.requiredStatusChecks = requiredStatusChecks
            self.enforceAdmins = enforceAdmins
            self.requiredPullRequestReviews = requiredPullRequestReviews
            self.restrictions = restrictions
            self.requiredLinearHistory = requiredLinearHistory
            self.allowForcePushes = allowForcePushes
            self.allowDeletions = allowDeletions
            self.blockCreations = blockCreations
            self.requiredConversationResolution = requiredConversationResolution
            self.lockBranch = lockBranch
            self.allowForkSyncing = allowForkSyncing
        }
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Request.Replace.RequiredStatusChecks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Checks: Hashable, Sendable, JSON.Coded {
        public var context: Swift.String
        public var appId: Int64?

        public init(context: Swift.String, appId: Int64? = nil) {
            self.context = context
            self.appId = appId
        }
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Request.Replace.RequiredPullRequestReviews {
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

extension GitHubContracts4.Repos.Branches.Protection.Request.Replace.RequiredPullRequestReviews {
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

extension GitHubContracts4.Repos.Branches.Protection.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredStatusChecks: Hashable, Sendable, JSON.Coded {
        public var strict: Bool
        public var contexts: [Swift.String]
        public var checks: [GitHubContracts4.Repos.Branches.Protection.Request.Replace.RequiredStatusChecks.Checks]?

        public init(strict: Bool, contexts: [Swift.String], checks: [GitHubContracts4.Repos.Branches.Protection.Request.Replace.RequiredStatusChecks.Checks]? = nil) {
            self.strict = strict
            self.contexts = contexts
            self.checks = checks
        }
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredPullRequestReviews: Hashable, Sendable, JSON.Coded {
        public var dismissalRestrictions: GitHubContracts4.Repos.Branches.Protection.Request.Replace.RequiredPullRequestReviews.DismissalRestrictions?
        public var dismissStaleReviews: Bool?
        public var requireCodeOwnerReviews: Bool?
        public var requiredApprovingReviewCount: Int64?
        public var requireLastPushApproval: Bool?
        public var bypassPullRequestAllowances: GitHubContracts4.Repos.Branches.Protection.Request.Replace.RequiredPullRequestReviews.BypassPullRequestAllowances?

        public init(
            dismissalRestrictions: GitHubContracts4.Repos.Branches.Protection.Request.Replace.RequiredPullRequestReviews.DismissalRestrictions? = nil,
            dismissStaleReviews: Bool? = nil,
            requireCodeOwnerReviews: Bool? = nil,
            requiredApprovingReviewCount: Int64? = nil,
            requireLastPushApproval: Bool? = nil,
            bypassPullRequestAllowances: GitHubContracts4.Repos.Branches.Protection.Request.Replace.RequiredPullRequestReviews.BypassPullRequestAllowances? = nil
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

extension GitHubContracts4.Repos.Branches.Protection.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restrictions: Hashable, Sendable, JSON.Coded {
        public var users: [Swift.String]
        public var teams: [Swift.String]
        public var apps: [Swift.String]?

        public init(users: [Swift.String], teams: [Swift.String], apps: [Swift.String]? = nil) {
            self.users = users
            self.teams = teams
            self.apps = apps
        }
    }
}
