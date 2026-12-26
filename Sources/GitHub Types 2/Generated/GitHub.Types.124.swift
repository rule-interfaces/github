public import Coder
import Coder_Macros
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_6570
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_6570
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewCommentEvent: Hashable, Sendable, JSON.Coded {
        public var action: Swift.String
        public var pullRequest: GitHub.PullRequestMinimal
        public var comment: GitHub.PullRequestReviewCommentEvent.Comment

        public init(action: Swift.String, pullRequest: GitHub.PullRequestMinimal, comment: GitHub.PullRequestReviewCommentEvent.Comment) {
            self.action = action
            self.pullRequest = pullRequest
            self.comment = comment
        }
    }
}

extension GitHub.PullRequestReviewCommentEvent.Comment.User.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Bot": .bot
            case "User": .user
            case "Organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .bot: "Bot"
        case .user: "User"
        case .organization: "Organization"
        case .other(let value): value
        }
    }
}

extension GitHub.PullRequestReviewCommentEvent.Comment.User {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bot
        case user
        case organization
        case other(Swift.String)
    }
}

extension GitHub.PullRequestReviewCommentEvent.Comment.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Html: Hashable, Sendable, JSON.Coded {
        public var href: Coder::Coder.Text<IETF.RFC.`6570`.Template>

        public init(href: Coder::Coder.Text<IETF.RFC.`6570`.Template>) {
            self.href = href
        }
    }
}

extension GitHub.PullRequestReviewCommentEvent.Comment.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequest: Hashable, Sendable, JSON.Coded {
        public var href: Coder::Coder.Text<IETF.RFC.`6570`.Template>

        public init(href: Coder::Coder.Text<IETF.RFC.`6570`.Template>) {
            self.href = href
        }
    }
}

extension GitHub.PullRequestReviewCommentEvent.Comment.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfValue: Hashable, Sendable, JSON.Coded {
        public var href: Coder::Coder.Text<IETF.RFC.`6570`.Template>

        public init(href: Coder::Coder.Text<IETF.RFC.`6570`.Template>) {
            self.href = href
        }
    }
}

extension GitHub.PullRequestReviewCommentEvent.Comment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var deleted: Bool?
        public var email: Swift.String?
        public var eventsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>?
        public var followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var followingUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>?
        public var gistsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>?
        public var gravatarId: Swift.String?
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var id: Int64?
        public var login: Swift.String?
        public var name: Swift.String?
        public var nodeId: Swift.String?
        public var organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var siteAdmin: Bool?
        public var starredUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>?
        public var subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var type: GitHub.PullRequestReviewCommentEvent.Comment.User.TypeValue?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var userViewType: Swift.String?

        public init(
            avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            deleted: Bool? = nil,
            email: Swift.String? = nil,
            eventsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>? = nil,
            followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            followingUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>? = nil,
            gistsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>? = nil,
            gravatarId: Swift.String? = nil,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            id: Int64? = nil,
            login: Swift.String? = nil,
            name: Swift.String? = nil,
            nodeId: Swift.String? = nil,
            organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            siteAdmin: Bool? = nil,
            starredUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>? = nil,
            subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            type: GitHub.PullRequestReviewCommentEvent.Comment.User.TypeValue? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            userViewType: Swift.String? = nil
        ) {
            self.avatarUrl = avatarUrl
            self.deleted = deleted
            self.email = email
            self.eventsUrl = eventsUrl
            self.followersUrl = followersUrl
            self.followingUrl = followingUrl
            self.gistsUrl = gistsUrl
            self.gravatarId = gravatarId
            self.htmlUrl = htmlUrl
            self.id = id
            self.login = login
            self.name = name
            self.nodeId = nodeId
            self.organizationsUrl = organizationsUrl
            self.receivedEventsUrl = receivedEventsUrl
            self.reposUrl = reposUrl
            self.siteAdmin = siteAdmin
            self.starredUrl = starredUrl
            self.subscriptionsUrl = subscriptionsUrl
            self.type = type
            self.url = url
            self.userViewType = userViewType
        }
    }
}

extension GitHub.PullRequestReviewCommentEvent.Comment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var html: GitHub.PullRequestReviewCommentEvent.Comment.Links.Html
        public var pullRequest: GitHub.PullRequestReviewCommentEvent.Comment.Links.PullRequest
        public var `self`: GitHub.PullRequestReviewCommentEvent.Comment.Links.SelfValue

        public init(
            html: GitHub.PullRequestReviewCommentEvent.Comment.Links.Html,
            pullRequest: GitHub.PullRequestReviewCommentEvent.Comment.Links.PullRequest,
            self _self: GitHub.PullRequestReviewCommentEvent.Comment.Links.SelfValue
        ) {
            self.html = html
            self.pullRequest = pullRequest
            self.`self` = _self
        }
    }
}

extension GitHub.PullRequestReviewCommentEvent.Comment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reactions: Hashable, Sendable, JSON.Coded {
        @Named("+1")
        public var plusOne: Int64?
        @Named("-1")
        public var minusOne: Int64?
        public var confused: Int64?
        public var eyes: Int64?
        public var heart: Int64?
        public var hooray: Int64?
        public var laugh: Int64?
        public var rocket: Int64?
        public var totalCount: Int64?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            plusOne: Int64? = nil,
            minusOne: Int64? = nil,
            confused: Int64? = nil,
            eyes: Int64? = nil,
            heart: Int64? = nil,
            hooray: Int64? = nil,
            laugh: Int64? = nil,
            rocket: Int64? = nil,
            totalCount: Int64? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.plusOne = plusOne
            self.minusOne = minusOne
            self.confused = confused
            self.eyes = eyes
            self.heart = heart
            self.hooray = hooray
            self.laugh = laugh
            self.rocket = rocket
            self.totalCount = totalCount
            self.url = url
        }
    }
}

extension GitHub.PullRequestReviewCommentEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Comment: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var diffHunk: Swift.String
        public var path: Swift.String
        public var originalPosition: Int64
        public var commitId: Swift.String
        public var body: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var pullRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("_links")
        public var links: GitHub.PullRequestReviewCommentEvent.Comment.Links
        public var originalCommitId: Swift.String
        public var reactions: GitHub.PullRequestReviewCommentEvent.Comment.Reactions
        public var pullRequestReviewId: Int64?
        public var position: Int64?
        public var subjectType: Swift.String?
        public var user: GitHub.PullRequestReviewCommentEvent.Comment.User?
        public var inReplyToId: Int64?

        public init(
            id: Int64,
            nodeId: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            diffHunk: Swift.String,
            path: Swift.String,
            originalPosition: Int64,
            commitId: Swift.String,
            body: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            pullRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            links: GitHub.PullRequestReviewCommentEvent.Comment.Links,
            originalCommitId: Swift.String,
            reactions: GitHub.PullRequestReviewCommentEvent.Comment.Reactions,
            pullRequestReviewId: Int64? = nil,
            position: Int64? = nil,
            subjectType: Swift.String? = nil,
            user: GitHub.PullRequestReviewCommentEvent.Comment.User? = nil,
            inReplyToId: Int64? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.diffHunk = diffHunk
            self.path = path
            self.originalPosition = originalPosition
            self.commitId = commitId
            self.body = body
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.htmlUrl = htmlUrl
            self.pullRequestUrl = pullRequestUrl
            self.links = links
            self.originalCommitId = originalCommitId
            self.reactions = reactions
            self.pullRequestReviewId = pullRequestReviewId
            self.position = position
            self.subjectType = subjectType
            self.user = user
            self.inReplyToId = inReplyToId
        }
    }
}
