public import Coder
public import GitHub
public import GitHub_Types_2
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtectedBranch: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var requiredStatusChecks: GitHub.StatusCheckPolicy?
        public var requiredPullRequestReviews: GitHub.ProtectedBranch.RequiredPullRequestReviews?
        public var requiredSignatures: GitHub.ProtectedBranch.RequiredSignatures?
        public var enforceAdmins: GitHub.ProtectedBranch.EnforceAdmins?
        public var requiredLinearHistory: GitHub.ProtectedBranch.RequiredLinearHistory?
        public var allowForcePushes: GitHub.ProtectedBranch.AllowForcePushes?
        public var allowDeletions: GitHub.ProtectedBranch.AllowDeletions?
        public var restrictions: GitHub.BranchRestrictionPolicy?
        public var requiredConversationResolution: GitHub.ProtectedBranch.RequiredConversationResolution?
        public var blockCreations: GitHub.ProtectedBranch.BlockCreations?
        public var lockBranch: GitHub.ProtectedBranch.LockBranch?
        public var allowForkSyncing: GitHub.ProtectedBranch.AllowForkSyncing?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            requiredStatusChecks: GitHub.StatusCheckPolicy? = nil,
            requiredPullRequestReviews: GitHub.ProtectedBranch.RequiredPullRequestReviews? = nil,
            requiredSignatures: GitHub.ProtectedBranch.RequiredSignatures? = nil,
            enforceAdmins: GitHub.ProtectedBranch.EnforceAdmins? = nil,
            requiredLinearHistory: GitHub.ProtectedBranch.RequiredLinearHistory? = nil,
            allowForcePushes: GitHub.ProtectedBranch.AllowForcePushes? = nil,
            allowDeletions: GitHub.ProtectedBranch.AllowDeletions? = nil,
            restrictions: GitHub.BranchRestrictionPolicy? = nil,
            requiredConversationResolution: GitHub.ProtectedBranch.RequiredConversationResolution? = nil,
            blockCreations: GitHub.ProtectedBranch.BlockCreations? = nil,
            lockBranch: GitHub.ProtectedBranch.LockBranch? = nil,
            allowForkSyncing: GitHub.ProtectedBranch.AllowForkSyncing? = nil
        ) {
            self.url = url
            self.requiredStatusChecks = requiredStatusChecks
            self.requiredPullRequestReviews = requiredPullRequestReviews
            self.requiredSignatures = requiredSignatures
            self.enforceAdmins = enforceAdmins
            self.requiredLinearHistory = requiredLinearHistory
            self.allowForcePushes = allowForcePushes
            self.allowDeletions = allowDeletions
            self.restrictions = restrictions
            self.requiredConversationResolution = requiredConversationResolution
            self.blockCreations = blockCreations
            self.lockBranch = lockBranch
            self.allowForkSyncing = allowForkSyncing
        }
    }
}

extension GitHub.ProtectedBranch.RequiredPullRequestReviews {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DismissalRestrictions: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var usersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var teamsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var users: [GitHub.SimpleUser]
        public var teams: [GitHub.Team]
        public var apps: [GitHub.Integration?]?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            usersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            teamsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            users: [GitHub.SimpleUser],
            teams: [GitHub.Team],
            apps: [GitHub.Integration?]? = nil
        ) {
            self.url = url
            self.usersUrl = usersUrl
            self.teamsUrl = teamsUrl
            self.users = users
            self.teams = teams
            self.apps = apps
        }
    }
}

extension GitHub.ProtectedBranch.RequiredPullRequestReviews {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BypassPullRequestAllowances: Hashable, Sendable, JSON.Coded {
        public var users: [GitHub.SimpleUser]
        public var teams: [GitHub.Team]
        public var apps: [GitHub.Integration?]?

        public init(users: [GitHub.SimpleUser], teams: [GitHub.Team], apps: [GitHub.Integration?]? = nil) {
            self.users = users
            self.teams = teams
            self.apps = apps
        }
    }
}

extension GitHub.ProtectedBranch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredPullRequestReviews: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var dismissStaleReviews: Bool?
        public var requireCodeOwnerReviews: Bool?
        public var requiredApprovingReviewCount: Int64?
        public var requireLastPushApproval: Bool?
        public var dismissalRestrictions: GitHub.ProtectedBranch.RequiredPullRequestReviews.DismissalRestrictions?
        public var bypassPullRequestAllowances: GitHub.ProtectedBranch.RequiredPullRequestReviews.BypassPullRequestAllowances?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            dismissStaleReviews: Bool? = nil,
            requireCodeOwnerReviews: Bool? = nil,
            requiredApprovingReviewCount: Int64? = nil,
            requireLastPushApproval: Bool? = nil,
            dismissalRestrictions: GitHub.ProtectedBranch.RequiredPullRequestReviews.DismissalRestrictions? = nil,
            bypassPullRequestAllowances: GitHub.ProtectedBranch.RequiredPullRequestReviews.BypassPullRequestAllowances? = nil
        ) {
            self.url = url
            self.dismissStaleReviews = dismissStaleReviews
            self.requireCodeOwnerReviews = requireCodeOwnerReviews
            self.requiredApprovingReviewCount = requiredApprovingReviewCount
            self.requireLastPushApproval = requireLastPushApproval
            self.dismissalRestrictions = dismissalRestrictions
            self.bypassPullRequestAllowances = bypassPullRequestAllowances
        }
    }
}

extension GitHub.ProtectedBranch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredSignatures: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var enabled: Bool

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, enabled: Bool) {
            self.url = url
            self.enabled = enabled
        }
    }
}

extension GitHub.ProtectedBranch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnforceAdmins: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var enabled: Bool

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, enabled: Bool) {
            self.url = url
            self.enabled = enabled
        }
    }
}

extension GitHub.ProtectedBranch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredLinearHistory: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension GitHub.ProtectedBranch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowForcePushes: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension GitHub.ProtectedBranch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowDeletions: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension GitHub.ProtectedBranch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredConversationResolution: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension GitHub.ProtectedBranch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlockCreations: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension GitHub.ProtectedBranch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LockBranch: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension GitHub.ProtectedBranch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowForkSyncing: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}
