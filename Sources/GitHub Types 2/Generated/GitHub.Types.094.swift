public import Coder
import Coder_Macros
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReview: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var body: Swift.String
        public var state: Swift.String
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var pullRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("_links")
        public var links: GitHub.PullRequestReview.Links
        public var authorAssociation: GitHub.PullRequestReview.AuthorAssociation
        public var user: GitHub.NullableSimpleUser?
        public var isCopilotCodeReview: Bool?
        public var copilotCodeReviewEffort: Swift.String?
        public var submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var commitId: Swift.String?
        public var bodyHtml: Swift.String?
        public var bodyText: Swift.String?

        public init(
            id: Int64,
            nodeId: Swift.String,
            body: Swift.String,
            state: Swift.String,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            pullRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            links: GitHub.PullRequestReview.Links,
            authorAssociation: GitHub.PullRequestReview.AuthorAssociation,
            user: GitHub.NullableSimpleUser? = nil,
            isCopilotCodeReview: Bool? = nil,
            copilotCodeReviewEffort: Swift.String? = nil,
            submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            commitId: Swift.String? = nil,
            bodyHtml: Swift.String? = nil,
            bodyText: Swift.String? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.body = body
            self.state = state
            self.htmlUrl = htmlUrl
            self.pullRequestUrl = pullRequestUrl
            self.links = links
            self.authorAssociation = authorAssociation
            self.user = user
            self.isCopilotCodeReview = isCopilotCodeReview
            self.copilotCodeReviewEffort = copilotCodeReviewEffort
            self.submittedAt = submittedAt
            self.commitId = commitId
            self.bodyHtml = bodyHtml
            self.bodyText = bodyText
        }
    }
}

extension GitHub.PullRequestReview.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Html: Hashable, Sendable, JSON.Coded {
        public var href: Swift.String

        public init(href: Swift.String) {
            self.href = href
        }
    }
}

extension GitHub.PullRequestReview.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequest: Hashable, Sendable, JSON.Coded {
        public var href: Swift.String

        public init(href: Swift.String) {
            self.href = href
        }
    }
}

extension GitHub.PullRequestReview.AuthorAssociation {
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

extension GitHub.PullRequestReview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var html: GitHub.PullRequestReview.Links.Html
        public var pullRequest: GitHub.PullRequestReview.Links.PullRequest

        public init(html: GitHub.PullRequestReview.Links.Html, pullRequest: GitHub.PullRequestReview.Links.PullRequest) {
            self.html = html
            self.pullRequest = pullRequest
        }
    }
}

extension GitHub.PullRequestReview {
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
