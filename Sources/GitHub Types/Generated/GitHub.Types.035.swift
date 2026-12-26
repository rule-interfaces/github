public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAlertItems: Hashable, Sendable, JSON.Coded {
        public var number: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var instancesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var rule: GitHub.CodeScanningAlertRuleSummary
        public var tool: GitHub.CodeScanningAnalysisTool
        public var mostRecentInstance: GitHub.CodeScanningAlertInstance
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: GitHub.CodeScanningAlertItems.State?
        public var fixedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dismissedBy: GitHub.NullableSimpleUser?
        public var dismissedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dismissedReason: GitHub.CodeScanningAlertItems.DismissedReason?
        public var dismissedComment: Swift.String?
        public var dismissalApprovedBy: GitHub.NullableSimpleUser?
        public var assignees: [GitHub.SimpleUser]?
        public var linkedPullRequests: [GitHub.PullRequestsOnAlerts]?
        public var linkedIssues: [GitHub.CodeScanningAlertLinkedIssue]?

        public init(
            number: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            instancesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            rule: GitHub.CodeScanningAlertRuleSummary,
            tool: GitHub.CodeScanningAnalysisTool,
            mostRecentInstance: GitHub.CodeScanningAlertInstance,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: GitHub.CodeScanningAlertItems.State? = nil,
            fixedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dismissedBy: GitHub.NullableSimpleUser? = nil,
            dismissedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dismissedReason: GitHub.CodeScanningAlertItems.DismissedReason? = nil,
            dismissedComment: Swift.String? = nil,
            dismissalApprovedBy: GitHub.NullableSimpleUser? = nil,
            assignees: [GitHub.SimpleUser]? = nil,
            linkedPullRequests: [GitHub.PullRequestsOnAlerts]? = nil,
            linkedIssues: [GitHub.CodeScanningAlertLinkedIssue]? = nil
        ) {
            self.number = number
            self.createdAt = createdAt
            self.url = url
            self.htmlUrl = htmlUrl
            self.instancesUrl = instancesUrl
            self.rule = rule
            self.tool = tool
            self.mostRecentInstance = mostRecentInstance
            self.updatedAt = updatedAt
            self.state = state
            self.fixedAt = fixedAt
            self.dismissedBy = dismissedBy
            self.dismissedAt = dismissedAt
            self.dismissedReason = dismissedReason
            self.dismissedComment = dismissedComment
            self.dismissalApprovedBy = dismissalApprovedBy
            self.assignees = assignees
            self.linkedPullRequests = linkedPullRequests
            self.linkedIssues = linkedIssues
        }
    }
}

extension GitHub.CodeScanningAlertItems.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "open": .open
            case "dismissed": .dismissed
            case "fixed": .fixed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .open: "open"
        case .dismissed: "dismissed"
        case .fixed: "fixed"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeScanningAlertItems.DismissedReason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "false positive": .falsePositive
            case "won't fix": .wonTFix
            case "used in tests": .usedInTests
            case "mitigated": .mitigated
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .falsePositive: "false positive"
        case .wonTFix: "won't fix"
        case .usedInTests: "used in tests"
        case .mitigated: "mitigated"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeScanningAlertItems {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case dismissed
        case fixed
        case other(Swift.String)
    }
}

extension GitHub.CodeScanningAlertItems {
    public enum DismissedReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case falsePositive
        case wonTFix
        case usedInTests
        case mitigated
        case other(Swift.String)
    }
}
