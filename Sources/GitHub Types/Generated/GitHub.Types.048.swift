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
    public struct IssueEvent: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var event: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var actor: GitHub.NullableSimpleUser?
        public var commitId: Swift.String?
        public var commitUrl: Swift.String?
        public var issue: GitHub.NullableIssue?
        public var label: GitHub.IssueEventLabel?
        public var assignee: GitHub.NullableSimpleUser?
        public var assigner: GitHub.NullableSimpleUser?
        public var reviewRequester: GitHub.NullableSimpleUser?
        public var requestedReviewer: GitHub.NullableSimpleUser?
        public var requestedTeam: GitHub.Team?
        public var dismissedReview: GitHub.IssueEventDismissedReview?
        public var milestone: GitHub.IssueEventMilestone?
        public var projectCard: GitHub.IssueEventProjectCard?
        public var rename: GitHub.IssueEventRename?
        public var issueType: GitHub.IssueTypeWebhook?
        public var prevIssueType: GitHub.IssueTypeWebhook?
        public var subIssue: GitHub.NullableIssueReference?
        public var parentIssue: GitHub.NullableIssueReference?
        public var blockedBy: GitHub.NullableIssueReference?
        public var blocking: GitHub.NullableIssueReference?
        public var intent: GitHub.NullableIssueEventIntent?
        public var authorAssociation: GitHub.IssueEvent.AuthorAssociation?
        public var lockReason: Swift.String?
        public var performedViaGithubApp: GitHub.NullableIntegration?

        public init(
            id: Int64,
            nodeId: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            event: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            actor: GitHub.NullableSimpleUser? = nil,
            commitId: Swift.String? = nil,
            commitUrl: Swift.String? = nil,
            issue: GitHub.NullableIssue? = nil,
            label: GitHub.IssueEventLabel? = nil,
            assignee: GitHub.NullableSimpleUser? = nil,
            assigner: GitHub.NullableSimpleUser? = nil,
            reviewRequester: GitHub.NullableSimpleUser? = nil,
            requestedReviewer: GitHub.NullableSimpleUser? = nil,
            requestedTeam: GitHub.Team? = nil,
            dismissedReview: GitHub.IssueEventDismissedReview? = nil,
            milestone: GitHub.IssueEventMilestone? = nil,
            projectCard: GitHub.IssueEventProjectCard? = nil,
            rename: GitHub.IssueEventRename? = nil,
            issueType: GitHub.IssueTypeWebhook? = nil,
            prevIssueType: GitHub.IssueTypeWebhook? = nil,
            subIssue: GitHub.NullableIssueReference? = nil,
            parentIssue: GitHub.NullableIssueReference? = nil,
            blockedBy: GitHub.NullableIssueReference? = nil,
            blocking: GitHub.NullableIssueReference? = nil,
            intent: GitHub.NullableIssueEventIntent? = nil,
            authorAssociation: GitHub.IssueEvent.AuthorAssociation? = nil,
            lockReason: Swift.String? = nil,
            performedViaGithubApp: GitHub.NullableIntegration? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.event = event
            self.createdAt = createdAt
            self.actor = actor
            self.commitId = commitId
            self.commitUrl = commitUrl
            self.issue = issue
            self.label = label
            self.assignee = assignee
            self.assigner = assigner
            self.reviewRequester = reviewRequester
            self.requestedReviewer = requestedReviewer
            self.requestedTeam = requestedTeam
            self.dismissedReview = dismissedReview
            self.milestone = milestone
            self.projectCard = projectCard
            self.rename = rename
            self.issueType = issueType
            self.prevIssueType = prevIssueType
            self.subIssue = subIssue
            self.parentIssue = parentIssue
            self.blockedBy = blockedBy
            self.blocking = blocking
            self.intent = intent
            self.authorAssociation = authorAssociation
            self.lockReason = lockReason
            self.performedViaGithubApp = performedViaGithubApp
        }
    }
}

extension GitHub.IssueEvent.AuthorAssociation {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "COLLABORATOR": .collaborator
            case "CONTRIBUTOR": .contributor
            case "FIRST_TIMER": .firstTimer
            case "FIRST_TIME_CONTRIBUTOR": .firstTimeContributor
            case "MANNEQUIN": .mannequin
            case "MEMBER": .member
            case "NONE": .none
            case "OWNER": .owner
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .collaborator: "COLLABORATOR"
        case .contributor: "CONTRIBUTOR"
        case .firstTimer: "FIRST_TIMER"
        case .firstTimeContributor: "FIRST_TIME_CONTRIBUTOR"
        case .mannequin: "MANNEQUIN"
        case .member: "MEMBER"
        case .none: "NONE"
        case .owner: "OWNER"
        case .other(let value): value
        }
    }
}

extension GitHub.IssueEvent {
    public enum AuthorAssociation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case collaborator
        case contributor
        case firstTimer
        case firstTimeContributor
        case mannequin
        case member
        case none
        case owner
        case other(Swift.String)
    }
}
