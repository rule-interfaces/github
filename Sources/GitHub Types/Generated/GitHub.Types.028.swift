public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchProtection: Hashable, Sendable, JSON.Coded {
        public var url: Swift.String?
        public var enabled: Bool?
        public var requiredStatusChecks: GitHub.ProtectedBranchRequiredStatusCheck?
        public var enforceAdmins: GitHub.ProtectedBranchAdminEnforced?
        public var requiredPullRequestReviews: GitHub.ProtectedBranchPullRequestReview?
        public var restrictions: GitHub.BranchRestrictionPolicy?
        public var requiredLinearHistory: GitHub.BranchProtection.RequiredLinearHistory?
        public var allowForcePushes: GitHub.BranchProtection.AllowForcePushes?
        public var allowDeletions: GitHub.BranchProtection.AllowDeletions?
        public var blockCreations: GitHub.BranchProtection.BlockCreations?
        public var requiredConversationResolution: GitHub.BranchProtection.RequiredConversationResolution?
        public var name: Swift.String?
        public var protectionUrl: Swift.String?
        public var requiredSignatures: GitHub.BranchProtection.RequiredSignatures?
        public var lockBranch: GitHub.BranchProtection.LockBranch?
        public var allowForkSyncing: GitHub.BranchProtection.AllowForkSyncing?

        public init(
            url: Swift.String? = nil,
            enabled: Bool? = nil,
            requiredStatusChecks: GitHub.ProtectedBranchRequiredStatusCheck? = nil,
            enforceAdmins: GitHub.ProtectedBranchAdminEnforced? = nil,
            requiredPullRequestReviews: GitHub.ProtectedBranchPullRequestReview? = nil,
            restrictions: GitHub.BranchRestrictionPolicy? = nil,
            requiredLinearHistory: GitHub.BranchProtection.RequiredLinearHistory? = nil,
            allowForcePushes: GitHub.BranchProtection.AllowForcePushes? = nil,
            allowDeletions: GitHub.BranchProtection.AllowDeletions? = nil,
            blockCreations: GitHub.BranchProtection.BlockCreations? = nil,
            requiredConversationResolution: GitHub.BranchProtection.RequiredConversationResolution? = nil,
            name: Swift.String? = nil,
            protectionUrl: Swift.String? = nil,
            requiredSignatures: GitHub.BranchProtection.RequiredSignatures? = nil,
            lockBranch: GitHub.BranchProtection.LockBranch? = nil,
            allowForkSyncing: GitHub.BranchProtection.AllowForkSyncing? = nil
        ) {
            self.url = url
            self.enabled = enabled
            self.requiredStatusChecks = requiredStatusChecks
            self.enforceAdmins = enforceAdmins
            self.requiredPullRequestReviews = requiredPullRequestReviews
            self.restrictions = restrictions
            self.requiredLinearHistory = requiredLinearHistory
            self.allowForcePushes = allowForcePushes
            self.allowDeletions = allowDeletions
            self.blockCreations = blockCreations
            self.requiredConversationResolution = requiredConversationResolution
            self.name = name
            self.protectionUrl = protectionUrl
            self.requiredSignatures = requiredSignatures
            self.lockBranch = lockBranch
            self.allowForkSyncing = allowForkSyncing
        }
    }
}

extension GitHub.BranchProtection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredLinearHistory: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension GitHub.BranchProtection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowForcePushes: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension GitHub.BranchProtection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowDeletions: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension GitHub.BranchProtection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlockCreations: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension GitHub.BranchProtection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredConversationResolution: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension GitHub.BranchProtection {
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

extension GitHub.BranchProtection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LockBranch: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension GitHub.BranchProtection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowForkSyncing: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}
