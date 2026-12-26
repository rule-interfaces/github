public import Coder
import Coder_Macros
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewEvent: Hashable, Sendable, JSON.Coded {
        public var action: Swift.String
        public var review: GitHub.PullRequestReviewEvent.Review
        public var pullRequest: GitHub.PullRequestMinimal

        public init(action: Swift.String, review: GitHub.PullRequestReviewEvent.Review, pullRequest: GitHub.PullRequestMinimal) {
            self.action = action
            self.review = review
            self.pullRequest = pullRequest
        }
    }
}

extension GitHub.PullRequestReviewEvent.Review.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Html: Hashable, Sendable, JSON.Coded {
        public var href: Swift.String

        public init(href: Swift.String) {
            self.href = href
        }
    }
}

extension GitHub.PullRequestReviewEvent.Review.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequest: Hashable, Sendable, JSON.Coded {
        public var href: Swift.String

        public init(href: Swift.String) {
            self.href = href
        }
    }
}

extension GitHub.PullRequestReviewEvent.Review {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var html: GitHub.PullRequestReviewEvent.Review.Links.Html
        public var pullRequest: GitHub.PullRequestReviewEvent.Review.Links.PullRequest

        public init(html: GitHub.PullRequestReviewEvent.Review.Links.Html, pullRequest: GitHub.PullRequestReviewEvent.Review.Links.PullRequest) {
            self.html = html
            self.pullRequest = pullRequest
        }
    }
}

extension GitHub.PullRequestReviewEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Review: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var nodeId: Swift.String?
        public var user: GitHub.NullableSimpleUser?
        public var body: Swift.String?
        public var commitId: Swift.String?
        public var submittedAt: Swift.String?
        public var state: Swift.String?
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var pullRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("_links")
        public var links: GitHub.PullRequestReviewEvent.Review.Links?
        public var updatedAt: Swift.String?

        public init(
            id: Int64? = nil,
            nodeId: Swift.String? = nil,
            user: GitHub.NullableSimpleUser? = nil,
            body: Swift.String? = nil,
            commitId: Swift.String? = nil,
            submittedAt: Swift.String? = nil,
            state: Swift.String? = nil,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            pullRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: GitHub.PullRequestReviewEvent.Review.Links? = nil,
            updatedAt: Swift.String? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.user = user
            self.body = body
            self.commitId = commitId
            self.submittedAt = submittedAt
            self.state = state
            self.htmlUrl = htmlUrl
            self.pullRequestUrl = pullRequestUrl
            self.links = links
            self.updatedAt = updatedAt
        }
    }
}
