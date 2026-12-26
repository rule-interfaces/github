public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    public enum RepositoryRuleDetailed: Hashable, Sendable, JSON.Coded {
        indirect case creation(GitHub.RepositoryRuleDetailed.Creation)
        indirect case update(GitHub.RepositoryRuleDetailed.Update)
        indirect case deletion(GitHub.RepositoryRuleDetailed.Deletion)
        indirect case requiredLinearHistory(GitHub.RepositoryRuleDetailed.RequiredLinearHistory)
        indirect case mergeQueue(GitHub.RepositoryRuleDetailed.MergeQueue)
        indirect case requiredDeployments(GitHub.RepositoryRuleDetailed.RequiredDeployments)
        indirect case requiredSignatures(GitHub.RepositoryRuleDetailed.RequiredSignatures)
        indirect case pullRequest(GitHub.RepositoryRuleDetailed.PullRequest)
        indirect case requiredStatusChecks(GitHub.RepositoryRuleDetailed.RequiredStatusChecks)
        indirect case nonFastForward(GitHub.RepositoryRuleDetailed.NonFastForward)
        indirect case commitMessagePattern(GitHub.RepositoryRuleDetailed.CommitMessagePattern)
        indirect case commitAuthorEmailPattern(GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern)
        indirect case committerEmailPattern(GitHub.RepositoryRuleDetailed.CommitterEmailPattern)
        indirect case branchNamePattern(GitHub.RepositoryRuleDetailed.BranchNamePattern)
        indirect case tagNamePattern(GitHub.RepositoryRuleDetailed.TagNamePattern)
        indirect case workflows(GitHub.RepositoryRuleDetailed.Workflows)
        indirect case codeScanning(GitHub.RepositoryRuleDetailed.CodeScanning)
        indirect case codeQuality(GitHub.RepositoryRuleDetailed.CodeQuality)
        indirect case codeCoverage(GitHub.RepositoryRuleDetailed.CodeCoverage)
        indirect case copilotCodeReview(GitHub.RepositoryRuleDetailed.CopilotCodeReview)
        indirect case licenseComplianceScanning(GitHub.RepositoryRuleDetailed.LicenseComplianceScanning)
        indirect case filePathRestriction(GitHub.RepositoryRuleDetailed.FilePathRestriction)
        indirect case maxFilePathLength(GitHub.RepositoryRuleDetailed.MaxFilePathLength)
        indirect case fileExtensionRestriction(GitHub.RepositoryRuleDetailed.FileExtensionRestriction)
        indirect case maxFileSize(GitHub.RepositoryRuleDetailed.MaxFileSize)
        case other(JSON)
    }
}

extension GitHub.RepositoryRuleDetailed.Creation.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.Creation.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.Creation {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case creation
    }
}

extension GitHub.RepositoryRuleDetailed.Creation {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.Update.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.Update.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.Update {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case update
    }
}

extension GitHub.RepositoryRuleDetailed.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var updateAllowsFetchAndMerge: Bool

        public init(updateAllowsFetchAndMerge: Bool) {
            self.updateAllowsFetchAndMerge = updateAllowsFetchAndMerge
        }
    }
}

extension GitHub.RepositoryRuleDetailed.Update {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.Deletion.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.Deletion.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.Deletion {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deletion
    }
}

extension GitHub.RepositoryRuleDetailed.Deletion {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.RequiredLinearHistory.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.RequiredLinearHistory.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.RequiredLinearHistory {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requiredLinearHistory = "required_linear_history"
    }
}

extension GitHub.RepositoryRuleDetailed.RequiredLinearHistory {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.MergeQueue.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.MergeQueue.Parameters.GroupingStrategy {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "ALLGREEN": .allgreen
            case "HEADGREEN": .headgreen
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .allgreen: "ALLGREEN"
        case .headgreen: "HEADGREEN"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.MergeQueue.Parameters.MergeMethod {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "MERGE": .merge
            case "SQUASH": .squash
            case "REBASE": .rebase
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .merge: "MERGE"
        case .squash: "SQUASH"
        case .rebase: "REBASE"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.MergeQueue.Parameters {
    public enum GroupingStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allgreen
        case headgreen
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.MergeQueue.Parameters {
    public enum MergeMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merge
        case squash
        case rebase
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.MergeQueue.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.MergeQueue {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mergeQueue = "merge_queue"
    }
}

extension GitHub.RepositoryRuleDetailed.MergeQueue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var checkResponseTimeoutMinutes: Int64
        public var groupingStrategy: GitHub.RepositoryRuleDetailed.MergeQueue.Parameters.GroupingStrategy
        public var maxEntriesToBuild: Int64
        public var maxEntriesToMerge: Int64
        public var mergeMethod: GitHub.RepositoryRuleDetailed.MergeQueue.Parameters.MergeMethod
        public var minEntriesToMerge: Int64
        public var minEntriesToMergeWaitMinutes: Int64

        public init(
            checkResponseTimeoutMinutes: Int64,
            groupingStrategy: GitHub.RepositoryRuleDetailed.MergeQueue.Parameters.GroupingStrategy,
            maxEntriesToBuild: Int64,
            maxEntriesToMerge: Int64,
            mergeMethod: GitHub.RepositoryRuleDetailed.MergeQueue.Parameters.MergeMethod,
            minEntriesToMerge: Int64,
            minEntriesToMergeWaitMinutes: Int64
        ) {
            self.checkResponseTimeoutMinutes = checkResponseTimeoutMinutes
            self.groupingStrategy = groupingStrategy
            self.maxEntriesToBuild = maxEntriesToBuild
            self.maxEntriesToMerge = maxEntriesToMerge
            self.mergeMethod = mergeMethod
            self.minEntriesToMerge = minEntriesToMerge
            self.minEntriesToMergeWaitMinutes = minEntriesToMergeWaitMinutes
        }
    }
}

extension GitHub.RepositoryRuleDetailed.MergeQueue {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.RequiredDeployments.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.RequiredDeployments.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.RequiredDeployments {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requiredDeployments = "required_deployments"
    }
}

extension GitHub.RepositoryRuleDetailed.RequiredDeployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var requiredDeploymentEnvironments: [Swift.String]

        public init(requiredDeploymentEnvironments: [Swift.String]) {
            self.requiredDeploymentEnvironments = requiredDeploymentEnvironments
        }
    }
}

extension GitHub.RepositoryRuleDetailed.RequiredDeployments {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.RequiredSignatures.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.RequiredSignatures.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.RequiredSignatures {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requiredSignatures = "required_signatures"
    }
}

extension GitHub.RepositoryRuleDetailed.RequiredSignatures {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.PullRequest.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.PullRequest.Parameters.AllowedMergeMethods {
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

extension GitHub.RepositoryRuleDetailed.PullRequest.Parameters {
    public enum AllowedMergeMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merge
        case squash
        case rebase
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.PullRequest.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.PullRequest {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pullRequest = "pull_request"
    }
}

extension GitHub.RepositoryRuleDetailed.PullRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var dismissStaleReviewsOnPush: Bool
        public var requireCodeOwnerReview: Bool
        public var requireLastPushApproval: Bool
        public var requiredApprovingReviewCount: Int64
        public var requiredReviewThreadResolution: Bool
        public var allowedMergeMethods: [GitHub.RepositoryRuleDetailed.PullRequest.Parameters.AllowedMergeMethods]?
        public var dismissalRestriction: GitHub.RepositoryRuleParamsDismissalRestriction?
        public var requireExtraApprovalForUnattributedChanges: Bool?
        public var requiredReviewers: [GitHub.RepositoryRuleParamsRequiredReviewerConfiguration]?

        public init(
            dismissStaleReviewsOnPush: Bool,
            requireCodeOwnerReview: Bool,
            requireLastPushApproval: Bool,
            requiredApprovingReviewCount: Int64,
            requiredReviewThreadResolution: Bool,
            allowedMergeMethods: [GitHub.RepositoryRuleDetailed.PullRequest.Parameters.AllowedMergeMethods]? = nil,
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

extension GitHub.RepositoryRuleDetailed.PullRequest {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.RequiredStatusChecks.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.RequiredStatusChecks.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.RequiredStatusChecks {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requiredStatusChecks = "required_status_checks"
    }
}

extension GitHub.RepositoryRuleDetailed.RequiredStatusChecks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var requiredStatusChecks: [GitHub.RepositoryRuleParamsStatusCheckConfiguration]
        public var strictRequiredStatusChecksPolicy: Bool
        public var doNotEnforceOnCreate: Bool?

        public init(requiredStatusChecks: [GitHub.RepositoryRuleParamsStatusCheckConfiguration], strictRequiredStatusChecksPolicy: Bool, doNotEnforceOnCreate: Bool? = nil) {
            self.requiredStatusChecks = requiredStatusChecks
            self.strictRequiredStatusChecksPolicy = strictRequiredStatusChecksPolicy
            self.doNotEnforceOnCreate = doNotEnforceOnCreate
        }
    }
}

extension GitHub.RepositoryRuleDetailed.RequiredStatusChecks {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.NonFastForward.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.NonFastForward.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.NonFastForward {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nonFastForward = "non_fast_forward"
    }
}

extension GitHub.RepositoryRuleDetailed.NonFastForward {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.CommitMessagePattern.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.CommitMessagePattern.Parameters.Operator {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "starts_with": .startsWith
            case "ends_with": .endsWith
            case "contains": .contains
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .startsWith: "starts_with"
        case .endsWith: "ends_with"
        case .contains: "contains"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.CommitMessagePattern.Parameters {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case startsWith
        case endsWith
        case contains
        case regex
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.CommitMessagePattern.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.CommitMessagePattern {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commitMessagePattern = "commit_message_pattern"
    }
}

extension GitHub.RepositoryRuleDetailed.CommitMessagePattern {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var `operator`: GitHub.RepositoryRuleDetailed.CommitMessagePattern.Parameters.Operator
        public var pattern: Swift.String
        public var name: Swift.String?
        public var negate: Bool?

        public init(operator: GitHub.RepositoryRuleDetailed.CommitMessagePattern.Parameters.Operator, pattern: Swift.String, name: Swift.String? = nil, negate: Bool? = nil) {
            self.`operator` = `operator`
            self.pattern = pattern
            self.name = name
            self.negate = negate
        }
    }
}

extension GitHub.RepositoryRuleDetailed.CommitMessagePattern {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern.Parameters.Operator {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "starts_with": .startsWith
            case "ends_with": .endsWith
            case "contains": .contains
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .startsWith: "starts_with"
        case .endsWith: "ends_with"
        case .contains: "contains"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern.Parameters {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case startsWith
        case endsWith
        case contains
        case regex
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commitAuthorEmailPattern = "commit_author_email_pattern"
    }
}

extension GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var `operator`: GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern.Parameters.Operator
        public var pattern: Swift.String
        public var name: Swift.String?
        public var negate: Bool?

        public init(operator: GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern.Parameters.Operator, pattern: Swift.String, name: Swift.String? = nil, negate: Bool? = nil) {
            self.`operator` = `operator`
            self.pattern = pattern
            self.name = name
            self.negate = negate
        }
    }
}

extension GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.CommitterEmailPattern.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.CommitterEmailPattern.Parameters.Operator {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "starts_with": .startsWith
            case "ends_with": .endsWith
            case "contains": .contains
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .startsWith: "starts_with"
        case .endsWith: "ends_with"
        case .contains: "contains"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.CommitterEmailPattern.Parameters {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case startsWith
        case endsWith
        case contains
        case regex
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.CommitterEmailPattern.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.CommitterEmailPattern {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case committerEmailPattern = "committer_email_pattern"
    }
}

extension GitHub.RepositoryRuleDetailed.CommitterEmailPattern {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var `operator`: GitHub.RepositoryRuleDetailed.CommitterEmailPattern.Parameters.Operator
        public var pattern: Swift.String
        public var name: Swift.String?
        public var negate: Bool?

        public init(operator: GitHub.RepositoryRuleDetailed.CommitterEmailPattern.Parameters.Operator, pattern: Swift.String, name: Swift.String? = nil, negate: Bool? = nil) {
            self.`operator` = `operator`
            self.pattern = pattern
            self.name = name
            self.negate = negate
        }
    }
}

extension GitHub.RepositoryRuleDetailed.CommitterEmailPattern {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.BranchNamePattern.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.BranchNamePattern.Parameters.Operator {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "starts_with": .startsWith
            case "ends_with": .endsWith
            case "contains": .contains
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .startsWith: "starts_with"
        case .endsWith: "ends_with"
        case .contains: "contains"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.BranchNamePattern.Parameters {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case startsWith
        case endsWith
        case contains
        case regex
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.BranchNamePattern.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.BranchNamePattern {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case branchNamePattern = "branch_name_pattern"
    }
}

extension GitHub.RepositoryRuleDetailed.BranchNamePattern {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var `operator`: GitHub.RepositoryRuleDetailed.BranchNamePattern.Parameters.Operator
        public var pattern: Swift.String
        public var name: Swift.String?
        public var negate: Bool?

        public init(operator: GitHub.RepositoryRuleDetailed.BranchNamePattern.Parameters.Operator, pattern: Swift.String, name: Swift.String? = nil, negate: Bool? = nil) {
            self.`operator` = `operator`
            self.pattern = pattern
            self.name = name
            self.negate = negate
        }
    }
}

extension GitHub.RepositoryRuleDetailed.BranchNamePattern {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.TagNamePattern.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.TagNamePattern.Parameters.Operator {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "starts_with": .startsWith
            case "ends_with": .endsWith
            case "contains": .contains
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .startsWith: "starts_with"
        case .endsWith: "ends_with"
        case .contains: "contains"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.TagNamePattern.Parameters {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case startsWith
        case endsWith
        case contains
        case regex
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.TagNamePattern.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.TagNamePattern {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tagNamePattern = "tag_name_pattern"
    }
}

extension GitHub.RepositoryRuleDetailed.TagNamePattern {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var `operator`: GitHub.RepositoryRuleDetailed.TagNamePattern.Parameters.Operator
        public var pattern: Swift.String
        public var name: Swift.String?
        public var negate: Bool?

        public init(operator: GitHub.RepositoryRuleDetailed.TagNamePattern.Parameters.Operator, pattern: Swift.String, name: Swift.String? = nil, negate: Bool? = nil) {
            self.`operator` = `operator`
            self.pattern = pattern
            self.name = name
            self.negate = negate
        }
    }
}

extension GitHub.RepositoryRuleDetailed.TagNamePattern {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.Workflows.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.Workflows.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.Workflows {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workflows
    }
}

extension GitHub.RepositoryRuleDetailed.Workflows {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var workflows: [GitHub.RepositoryRuleParamsWorkflowFileReference]
        public var doNotEnforceOnCreate: Bool?

        public init(workflows: [GitHub.RepositoryRuleParamsWorkflowFileReference], doNotEnforceOnCreate: Bool? = nil) {
            self.workflows = workflows
            self.doNotEnforceOnCreate = doNotEnforceOnCreate
        }
    }
}

extension GitHub.RepositoryRuleDetailed.Workflows {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.CodeScanning.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.CodeScanning.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.CodeScanning {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeScanning = "code_scanning"
    }
}

extension GitHub.RepositoryRuleDetailed.CodeScanning {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var codeScanningTools: [GitHub.RepositoryRuleParamsCodeScanningTool]

        public init(codeScanningTools: [GitHub.RepositoryRuleParamsCodeScanningTool]) {
            self.codeScanningTools = codeScanningTools
        }
    }
}

extension GitHub.RepositoryRuleDetailed.CodeScanning {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.CodeQuality.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.CodeQuality.Parameters.Severity {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "errors": .errors
            case "warnings": .warnings
            case "notes": .notes
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .errors: "errors"
        case .warnings: "warnings"
        case .notes: "notes"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.CodeQuality.Parameters {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case errors
        case warnings
        case notes
        case all
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.CodeQuality.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.CodeQuality {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeQuality = "code_quality"
    }
}

extension GitHub.RepositoryRuleDetailed.CodeQuality {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var severity: GitHub.RepositoryRuleDetailed.CodeQuality.Parameters.Severity

        public init(severity: GitHub.RepositoryRuleDetailed.CodeQuality.Parameters.Severity) {
            self.severity = severity
        }
    }
}

extension GitHub.RepositoryRuleDetailed.CodeQuality {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.CodeCoverage.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.CodeCoverage.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.CodeCoverage {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeCoverage = "code_coverage"
    }
}

extension GitHub.RepositoryRuleDetailed.CodeCoverage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var maxCoverageDrop: Double?
        public var minimumCoverage: Double?

        public init(maxCoverageDrop: Double? = nil, minimumCoverage: Double? = nil) {
            self.maxCoverageDrop = maxCoverageDrop
            self.minimumCoverage = minimumCoverage
        }
    }
}

extension GitHub.RepositoryRuleDetailed.CodeCoverage {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.CopilotCodeReview.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.CopilotCodeReview.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.CopilotCodeReview {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case copilotCodeReview = "copilot_code_review"
    }
}

extension GitHub.RepositoryRuleDetailed.CopilotCodeReview {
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

extension GitHub.RepositoryRuleDetailed.CopilotCodeReview {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.LicenseComplianceScanning.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.LicenseComplianceScanning.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.LicenseComplianceScanning {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case licenseComplianceScanning = "license_compliance_scanning"
    }
}

extension GitHub.RepositoryRuleDetailed.LicenseComplianceScanning {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.FilePathRestriction.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.FilePathRestriction.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.FilePathRestriction {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filePathRestriction = "file_path_restriction"
    }
}

extension GitHub.RepositoryRuleDetailed.FilePathRestriction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var restrictedFilePaths: [Swift.String]
        public var ignoredFilePaths: [Swift.String]?

        public init(restrictedFilePaths: [Swift.String], ignoredFilePaths: [Swift.String]? = nil) {
            self.restrictedFilePaths = restrictedFilePaths
            self.ignoredFilePaths = ignoredFilePaths
        }
    }
}

extension GitHub.RepositoryRuleDetailed.FilePathRestriction {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.MaxFilePathLength.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.MaxFilePathLength.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.MaxFilePathLength {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maxFilePathLength = "max_file_path_length"
    }
}

extension GitHub.RepositoryRuleDetailed.MaxFilePathLength {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var maxFilePathLength: Int64

        public init(maxFilePathLength: Int64) {
            self.maxFilePathLength = maxFilePathLength
        }
    }
}

extension GitHub.RepositoryRuleDetailed.MaxFilePathLength {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.FileExtensionRestriction.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.FileExtensionRestriction.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.FileExtensionRestriction {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileExtensionRestriction = "file_extension_restriction"
    }
}

extension GitHub.RepositoryRuleDetailed.FileExtensionRestriction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var restrictedFileExtensions: [Swift.String]

        public init(restrictedFileExtensions: [Swift.String]) {
            self.restrictedFileExtensions = restrictedFileExtensions
        }
    }
}

extension GitHub.RepositoryRuleDetailed.FileExtensionRestriction {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed.MaxFileSize.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDetailed.MaxFileSize.RulesetSourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "Repository"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleDetailed.MaxFileSize {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maxFileSize = "max_file_size"
    }
}

extension GitHub.RepositoryRuleDetailed.MaxFileSize {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var maxFileSize: Int64
        public var ignoredFilePaths: [Swift.String]?

        public init(maxFileSize: Int64, ignoredFilePaths: [Swift.String]? = nil) {
            self.maxFileSize = maxFileSize
            self.ignoredFilePaths = ignoredFilePaths
        }
    }
}

extension GitHub.RepositoryRuleDetailed.MaxFileSize {
    public enum RulesetSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleDetailed {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("creation") { return .creation(try GitHub.RepositoryRuleDetailed.Creation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update") { return .update(try GitHub.RepositoryRuleDetailed.Update.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("deletion") { return .deletion(try GitHub.RepositoryRuleDetailed.Deletion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("required_linear_history") {
                    return .requiredLinearHistory(try GitHub.RepositoryRuleDetailed.RequiredLinearHistory.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("merge_queue") { return .mergeQueue(try GitHub.RepositoryRuleDetailed.MergeQueue.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("required_deployments") { return .requiredDeployments(try GitHub.RepositoryRuleDetailed.RequiredDeployments.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("required_signatures") { return .requiredSignatures(try GitHub.RepositoryRuleDetailed.RequiredSignatures.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("pull_request") { return .pullRequest(try GitHub.RepositoryRuleDetailed.PullRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("required_status_checks") { return .requiredStatusChecks(try GitHub.RepositoryRuleDetailed.RequiredStatusChecks.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("non_fast_forward") { return .nonFastForward(try GitHub.RepositoryRuleDetailed.NonFastForward.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("commit_message_pattern") { return .commitMessagePattern(try GitHub.RepositoryRuleDetailed.CommitMessagePattern.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("commit_author_email_pattern") {
                    return .commitAuthorEmailPattern(try GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("committer_email_pattern") {
                    return .committerEmailPattern(try GitHub.RepositoryRuleDetailed.CommitterEmailPattern.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("branch_name_pattern") { return .branchNamePattern(try GitHub.RepositoryRuleDetailed.BranchNamePattern.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tag_name_pattern") { return .tagNamePattern(try GitHub.RepositoryRuleDetailed.TagNamePattern.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("workflows") { return .workflows(try GitHub.RepositoryRuleDetailed.Workflows.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_scanning") { return .codeScanning(try GitHub.RepositoryRuleDetailed.CodeScanning.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_quality") { return .codeQuality(try GitHub.RepositoryRuleDetailed.CodeQuality.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_coverage") { return .codeCoverage(try GitHub.RepositoryRuleDetailed.CodeCoverage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("copilot_code_review") { return .copilotCodeReview(try GitHub.RepositoryRuleDetailed.CopilotCodeReview.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("license_compliance_scanning") {
                    return .licenseComplianceScanning(try GitHub.RepositoryRuleDetailed.LicenseComplianceScanning.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("file_path_restriction") { return .filePathRestriction(try GitHub.RepositoryRuleDetailed.FilePathRestriction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("max_file_path_length") { return .maxFilePathLength(try GitHub.RepositoryRuleDetailed.MaxFilePathLength.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_extension_restriction") {
                    return .fileExtensionRestriction(try GitHub.RepositoryRuleDetailed.FileExtensionRestriction.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("max_file_size") { return .maxFileSize(try GitHub.RepositoryRuleDetailed.MaxFileSize.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .creation(let value): try GitHub.RepositoryRuleDetailed.Creation.coder.json(value)
                case .update(let value): try GitHub.RepositoryRuleDetailed.Update.coder.json(value)
                case .deletion(let value): try GitHub.RepositoryRuleDetailed.Deletion.coder.json(value)
                case .requiredLinearHistory(let value): try GitHub.RepositoryRuleDetailed.RequiredLinearHistory.coder.json(value)
                case .mergeQueue(let value): try GitHub.RepositoryRuleDetailed.MergeQueue.coder.json(value)
                case .requiredDeployments(let value): try GitHub.RepositoryRuleDetailed.RequiredDeployments.coder.json(value)
                case .requiredSignatures(let value): try GitHub.RepositoryRuleDetailed.RequiredSignatures.coder.json(value)
                case .pullRequest(let value): try GitHub.RepositoryRuleDetailed.PullRequest.coder.json(value)
                case .requiredStatusChecks(let value): try GitHub.RepositoryRuleDetailed.RequiredStatusChecks.coder.json(value)
                case .nonFastForward(let value): try GitHub.RepositoryRuleDetailed.NonFastForward.coder.json(value)
                case .commitMessagePattern(let value): try GitHub.RepositoryRuleDetailed.CommitMessagePattern.coder.json(value)
                case .commitAuthorEmailPattern(let value): try GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern.coder.json(value)
                case .committerEmailPattern(let value): try GitHub.RepositoryRuleDetailed.CommitterEmailPattern.coder.json(value)
                case .branchNamePattern(let value): try GitHub.RepositoryRuleDetailed.BranchNamePattern.coder.json(value)
                case .tagNamePattern(let value): try GitHub.RepositoryRuleDetailed.TagNamePattern.coder.json(value)
                case .workflows(let value): try GitHub.RepositoryRuleDetailed.Workflows.coder.json(value)
                case .codeScanning(let value): try GitHub.RepositoryRuleDetailed.CodeScanning.coder.json(value)
                case .codeQuality(let value): try GitHub.RepositoryRuleDetailed.CodeQuality.coder.json(value)
                case .codeCoverage(let value): try GitHub.RepositoryRuleDetailed.CodeCoverage.coder.json(value)
                case .copilotCodeReview(let value): try GitHub.RepositoryRuleDetailed.CopilotCodeReview.coder.json(value)
                case .licenseComplianceScanning(let value): try GitHub.RepositoryRuleDetailed.LicenseComplianceScanning.coder.json(value)
                case .filePathRestriction(let value): try GitHub.RepositoryRuleDetailed.FilePathRestriction.coder.json(value)
                case .maxFilePathLength(let value): try GitHub.RepositoryRuleDetailed.MaxFilePathLength.coder.json(value)
                case .fileExtensionRestriction(let value): try GitHub.RepositoryRuleDetailed.FileExtensionRestriction.coder.json(value)
                case .maxFileSize(let value): try GitHub.RepositoryRuleDetailed.MaxFileSize.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creation: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.Creation.TypeValue
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.Creation.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(rulesetSourceType: GitHub.RepositoryRuleDetailed.Creation.RulesetSourceType? = nil, rulesetSource: Swift.String? = nil, rulesetId: Int64? = nil) {
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .creation
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.Creation.TypeValue,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.Creation.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.Update.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.Update.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.Update.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.Update.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.Update.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .update
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.Update.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.Update.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.Update.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deletion: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.Deletion.TypeValue
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.Deletion.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(rulesetSourceType: GitHub.RepositoryRuleDetailed.Deletion.RulesetSourceType? = nil, rulesetSource: Swift.String? = nil, rulesetId: Int64? = nil) {
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .deletion
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.Deletion.TypeValue,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.Deletion.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredLinearHistory: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.RequiredLinearHistory.TypeValue
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.RequiredLinearHistory.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(rulesetSourceType: GitHub.RepositoryRuleDetailed.RequiredLinearHistory.RulesetSourceType? = nil, rulesetSource: Swift.String? = nil, rulesetId: Int64? = nil) {
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .requiredLinearHistory
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.RequiredLinearHistory.TypeValue,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.RequiredLinearHistory.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergeQueue: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.MergeQueue.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.MergeQueue.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.MergeQueue.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.MergeQueue.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.MergeQueue.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .mergeQueue
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.MergeQueue.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.MergeQueue.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.MergeQueue.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredDeployments: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.RequiredDeployments.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.RequiredDeployments.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.RequiredDeployments.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.RequiredDeployments.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.RequiredDeployments.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .requiredDeployments
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.RequiredDeployments.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.RequiredDeployments.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.RequiredDeployments.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredSignatures: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.RequiredSignatures.TypeValue
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.RequiredSignatures.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(rulesetSourceType: GitHub.RepositoryRuleDetailed.RequiredSignatures.RulesetSourceType? = nil, rulesetSource: Swift.String? = nil, rulesetId: Int64? = nil) {
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .requiredSignatures
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.RequiredSignatures.TypeValue,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.RequiredSignatures.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequest: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.PullRequest.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.PullRequest.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.PullRequest.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.PullRequest.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.PullRequest.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .pullRequest
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.PullRequest.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.PullRequest.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.PullRequest.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredStatusChecks: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.RequiredStatusChecks.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.RequiredStatusChecks.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.RequiredStatusChecks.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.RequiredStatusChecks.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.RequiredStatusChecks.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .requiredStatusChecks
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.RequiredStatusChecks.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.RequiredStatusChecks.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.RequiredStatusChecks.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NonFastForward: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.NonFastForward.TypeValue
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.NonFastForward.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(rulesetSourceType: GitHub.RepositoryRuleDetailed.NonFastForward.RulesetSourceType? = nil, rulesetSource: Swift.String? = nil, rulesetId: Int64? = nil) {
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .nonFastForward
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.NonFastForward.TypeValue,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.NonFastForward.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitMessagePattern: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.CommitMessagePattern.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.CommitMessagePattern.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.CommitMessagePattern.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.CommitMessagePattern.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.CommitMessagePattern.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .commitMessagePattern
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.CommitMessagePattern.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.CommitMessagePattern.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.CommitMessagePattern.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitAuthorEmailPattern: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .commitAuthorEmailPattern
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.CommitAuthorEmailPattern.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitterEmailPattern: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.CommitterEmailPattern.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.CommitterEmailPattern.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.CommitterEmailPattern.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.CommitterEmailPattern.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.CommitterEmailPattern.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .committerEmailPattern
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.CommitterEmailPattern.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.CommitterEmailPattern.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.CommitterEmailPattern.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchNamePattern: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.BranchNamePattern.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.BranchNamePattern.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.BranchNamePattern.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.BranchNamePattern.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.BranchNamePattern.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .branchNamePattern
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.BranchNamePattern.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.BranchNamePattern.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.BranchNamePattern.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagNamePattern: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.TagNamePattern.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.TagNamePattern.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.TagNamePattern.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.TagNamePattern.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.TagNamePattern.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .tagNamePattern
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.TagNamePattern.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.TagNamePattern.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.TagNamePattern.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workflows: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.Workflows.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.Workflows.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.Workflows.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.Workflows.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.Workflows.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .workflows
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.Workflows.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.Workflows.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.Workflows.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanning: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.CodeScanning.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.CodeScanning.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.CodeScanning.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.CodeScanning.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.CodeScanning.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .codeScanning
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.CodeScanning.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.CodeScanning.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.CodeScanning.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeQuality: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.CodeQuality.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.CodeQuality.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.CodeQuality.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.CodeQuality.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.CodeQuality.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .codeQuality
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.CodeQuality.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.CodeQuality.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.CodeQuality.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeCoverage: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.CodeCoverage.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.CodeCoverage.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.CodeCoverage.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.CodeCoverage.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.CodeCoverage.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .codeCoverage
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.CodeCoverage.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.CodeCoverage.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.CodeCoverage.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopilotCodeReview: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.CopilotCodeReview.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.CopilotCodeReview.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.CopilotCodeReview.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.CopilotCodeReview.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.CopilotCodeReview.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .copilotCodeReview
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.CopilotCodeReview.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.CopilotCodeReview.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.CopilotCodeReview.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LicenseComplianceScanning: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.LicenseComplianceScanning.TypeValue
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.LicenseComplianceScanning.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(rulesetSourceType: GitHub.RepositoryRuleDetailed.LicenseComplianceScanning.RulesetSourceType? = nil, rulesetSource: Swift.String? = nil, rulesetId: Int64? = nil) {
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .licenseComplianceScanning
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.LicenseComplianceScanning.TypeValue,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.LicenseComplianceScanning.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePathRestriction: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.FilePathRestriction.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.FilePathRestriction.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.FilePathRestriction.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.FilePathRestriction.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.FilePathRestriction.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .filePathRestriction
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.FilePathRestriction.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.FilePathRestriction.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.FilePathRestriction.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxFilePathLength: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.MaxFilePathLength.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.MaxFilePathLength.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.MaxFilePathLength.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.MaxFilePathLength.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.MaxFilePathLength.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .maxFilePathLength
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.MaxFilePathLength.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.MaxFilePathLength.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.MaxFilePathLength.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileExtensionRestriction: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.FileExtensionRestriction.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.FileExtensionRestriction.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.FileExtensionRestriction.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.FileExtensionRestriction.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.FileExtensionRestriction.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .fileExtensionRestriction
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.FileExtensionRestriction.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.FileExtensionRestriction.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.FileExtensionRestriction.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}

extension GitHub.RepositoryRuleDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxFileSize: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDetailed.MaxFileSize.TypeValue
        public var parameters: GitHub.RepositoryRuleDetailed.MaxFileSize.Parameters?
        public var rulesetSourceType: GitHub.RepositoryRuleDetailed.MaxFileSize.RulesetSourceType?
        public var rulesetSource: Swift.String?
        public var rulesetId: Int64?

        public init(
            parameters: GitHub.RepositoryRuleDetailed.MaxFileSize.Parameters? = nil,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.MaxFileSize.RulesetSourceType? = nil,
            rulesetSource: Swift.String? = nil,
            rulesetId: Int64? = nil
        ) {
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
            self.type = .maxFileSize
        }

        private init(
            type: GitHub.RepositoryRuleDetailed.MaxFileSize.TypeValue,
            parameters: GitHub.RepositoryRuleDetailed.MaxFileSize.Parameters?,
            rulesetSourceType: GitHub.RepositoryRuleDetailed.MaxFileSize.RulesetSourceType?,
            rulesetSource: Swift.String?,
            rulesetId: Int64?
        ) {
            self.type = type
            self.parameters = parameters
            self.rulesetSourceType = rulesetSourceType
            self.rulesetSource = rulesetSource
            self.rulesetId = rulesetId
        }
    }
}
