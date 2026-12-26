public import Coder
import Coder_Macros
public import GitHub
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimelineReviewedEvent: Hashable, Sendable, JSON.Coded {
        public var event: Swift.String
        public var id: Int64
        public var nodeId: Swift.String
        public var user: GitHub.SimpleUser
        public var state: Swift.String
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var pullRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("_links")
        public var links: GitHub.TimelineReviewedEvent.Links
        public var commitId: Swift.String
        public var authorAssociation: GitHub.TimelineReviewedEvent.AuthorAssociation
        public var body: Swift.String?
        public var submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var bodyHtml: Swift.String?
        public var bodyText: Swift.String?

        public init(
            event: Swift.String,
            id: Int64,
            nodeId: Swift.String,
            user: GitHub.SimpleUser,
            state: Swift.String,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            pullRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            links: GitHub.TimelineReviewedEvent.Links,
            commitId: Swift.String,
            authorAssociation: GitHub.TimelineReviewedEvent.AuthorAssociation,
            body: Swift.String? = nil,
            submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            bodyHtml: Swift.String? = nil,
            bodyText: Swift.String? = nil
        ) {
            self.event = event
            self.id = id
            self.nodeId = nodeId
            self.user = user
            self.state = state
            self.htmlUrl = htmlUrl
            self.pullRequestUrl = pullRequestUrl
            self.links = links
            self.commitId = commitId
            self.authorAssociation = authorAssociation
            self.body = body
            self.submittedAt = submittedAt
            self.updatedAt = updatedAt
            self.bodyHtml = bodyHtml
            self.bodyText = bodyText
        }
    }
}

extension GitHub.TimelineReviewedEvent.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Html: Hashable, Sendable, JSON.Coded {
        public var href: Swift.String

        public init(href: Swift.String) {
            self.href = href
        }
    }
}

extension GitHub.TimelineReviewedEvent.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequest: Hashable, Sendable, JSON.Coded {
        public var href: Swift.String

        public init(href: Swift.String) {
            self.href = href
        }
    }
}

extension GitHub.TimelineReviewedEvent.AuthorAssociation {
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

extension GitHub.TimelineReviewedEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var html: GitHub.TimelineReviewedEvent.Links.Html
        public var pullRequest: GitHub.TimelineReviewedEvent.Links.PullRequest

        public init(html: GitHub.TimelineReviewedEvent.Links.Html, pullRequest: GitHub.TimelineReviewedEvent.Links.PullRequest) {
            self.html = html
            self.pullRequest = pullRequest
        }
    }
}

extension GitHub.TimelineReviewedEvent {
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
