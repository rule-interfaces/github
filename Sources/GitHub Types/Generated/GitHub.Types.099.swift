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
    public struct TimelineCommentEvent: Hashable, Sendable, JSON.Coded {
        public var event: Swift.String
        public var actor: GitHub.SimpleUser
        public var id: Int64
        public var nodeId: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var user: GitHub.SimpleUser
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var issueUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var authorAssociation: GitHub.TimelineCommentEvent.AuthorAssociation
        public var body: Swift.String?
        public var bodyText: Swift.String?
        public var bodyHtml: Swift.String?
        public var performedViaGithubApp: GitHub.NullableIntegration?
        public var reactions: GitHub.ReactionRollup?
        public var pin: GitHub.NullablePinnedIssueComment?
        public var minimized: GitHub.NullableIssueCommentMinimized?

        public init(
            event: Swift.String,
            actor: GitHub.SimpleUser,
            id: Int64,
            nodeId: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            user: GitHub.SimpleUser,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            issueUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            authorAssociation: GitHub.TimelineCommentEvent.AuthorAssociation,
            body: Swift.String? = nil,
            bodyText: Swift.String? = nil,
            bodyHtml: Swift.String? = nil,
            performedViaGithubApp: GitHub.NullableIntegration? = nil,
            reactions: GitHub.ReactionRollup? = nil,
            pin: GitHub.NullablePinnedIssueComment? = nil,
            minimized: GitHub.NullableIssueCommentMinimized? = nil
        ) {
            self.event = event
            self.actor = actor
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.htmlUrl = htmlUrl
            self.user = user
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.issueUrl = issueUrl
            self.authorAssociation = authorAssociation
            self.body = body
            self.bodyText = bodyText
            self.bodyHtml = bodyHtml
            self.performedViaGithubApp = performedViaGithubApp
            self.reactions = reactions
            self.pin = pin
            self.minimized = minimized
        }
    }
}

extension GitHub.TimelineCommentEvent.AuthorAssociation {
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

extension GitHub.TimelineCommentEvent {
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
