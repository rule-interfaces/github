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
    public struct Discussion: Hashable, Sendable, JSON.Coded {
        public var body: Swift.String
        public var category: GitHub.Discussion.Category
        public var comments: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var htmlUrl: Swift.String
        public var id: Int64
        public var locked: Bool
        public var nodeId: Swift.String
        public var number: Int64
        public var repositoryUrl: Swift.String
        public var state: GitHub.Discussion.State
        public var title: Swift.String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var activeLockReason: Swift.String?
        public var answerChosenAt: Swift.String?
        public var answerChosenBy: GitHub.Discussion.AnswerChosenBy?
        public var answerHtmlUrl: Swift.String?
        public var authorAssociation: GitHub.Discussion.AuthorAssociation?
        public var reactions: GitHub.Discussion.Reactions?
        public var stateReason: GitHub.Discussion.StateReason?
        public var timelineUrl: Swift.String?
        public var user: GitHub.Discussion.User?
        public var labels: [GitHub.Label]?

        public init(
            body: Swift.String,
            category: GitHub.Discussion.Category,
            comments: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            htmlUrl: Swift.String,
            id: Int64,
            locked: Bool,
            nodeId: Swift.String,
            number: Int64,
            repositoryUrl: Swift.String,
            state: GitHub.Discussion.State,
            title: Swift.String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            activeLockReason: Swift.String? = nil,
            answerChosenAt: Swift.String? = nil,
            answerChosenBy: GitHub.Discussion.AnswerChosenBy? = nil,
            answerHtmlUrl: Swift.String? = nil,
            authorAssociation: GitHub.Discussion.AuthorAssociation? = nil,
            reactions: GitHub.Discussion.Reactions? = nil,
            stateReason: GitHub.Discussion.StateReason? = nil,
            timelineUrl: Swift.String? = nil,
            user: GitHub.Discussion.User? = nil,
            labels: [GitHub.Label]? = nil
        ) {
            self.body = body
            self.category = category
            self.comments = comments
            self.createdAt = createdAt
            self.htmlUrl = htmlUrl
            self.id = id
            self.locked = locked
            self.nodeId = nodeId
            self.number = number
            self.repositoryUrl = repositoryUrl
            self.state = state
            self.title = title
            self.updatedAt = updatedAt
            self.activeLockReason = activeLockReason
            self.answerChosenAt = answerChosenAt
            self.answerChosenBy = answerChosenBy
            self.answerHtmlUrl = answerHtmlUrl
            self.authorAssociation = authorAssociation
            self.reactions = reactions
            self.stateReason = stateReason
            self.timelineUrl = timelineUrl
            self.user = user
            self.labels = labels
        }
    }
}

extension GitHub.Discussion.AnswerChosenBy.TypeValue {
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

extension GitHub.Discussion.AnswerChosenBy {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bot
        case user
        case organization
        case other(Swift.String)
    }
}

extension GitHub.Discussion.AuthorAssociation {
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

extension GitHub.Discussion.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "open": .open
            case "closed": .closed
            case "locked": .locked
            case "converting": .converting
            case "transferring": .transferring
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .open: "open"
        case .closed: "closed"
        case .locked: "locked"
        case .converting: "converting"
        case .transferring: "transferring"
        case .other(let value): value
        }
    }
}

extension GitHub.Discussion.StateReason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "resolved": .resolved
            case "outdated": .outdated
            case "duplicate": .duplicate
            case "reopened": .reopened
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .resolved: "resolved"
        case .outdated: "outdated"
        case .duplicate: "duplicate"
        case .reopened: "reopened"
        case .other(let value): value
        }
    }
}

extension GitHub.Discussion.User.TypeValue {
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

extension GitHub.Discussion.User {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bot
        case user
        case organization
        case other(Swift.String)
    }
}

extension GitHub.Discussion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnswerChosenBy: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var login: Swift.String
        public var avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var deleted: Bool?
        public var email: Swift.String?
        public var eventsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>?
        public var followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var followingUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>?
        public var gistsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>?
        public var gravatarId: Swift.String?
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var name: Swift.String?
        public var nodeId: Swift.String?
        public var organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var siteAdmin: Bool?
        public var starredUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>?
        public var subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var type: GitHub.Discussion.AnswerChosenBy.TypeValue?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var userViewType: Swift.String?

        public init(
            id: Int64,
            login: Swift.String,
            avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            deleted: Bool? = nil,
            email: Swift.String? = nil,
            eventsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>? = nil,
            followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            followingUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>? = nil,
            gistsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>? = nil,
            gravatarId: Swift.String? = nil,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            name: Swift.String? = nil,
            nodeId: Swift.String? = nil,
            organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            siteAdmin: Bool? = nil,
            starredUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>? = nil,
            subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            type: GitHub.Discussion.AnswerChosenBy.TypeValue? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            userViewType: Swift.String? = nil
        ) {
            self.id = id
            self.login = login
            self.avatarUrl = avatarUrl
            self.deleted = deleted
            self.email = email
            self.eventsUrl = eventsUrl
            self.followersUrl = followersUrl
            self.followingUrl = followingUrl
            self.gistsUrl = gistsUrl
            self.gravatarId = gravatarId
            self.htmlUrl = htmlUrl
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

extension GitHub.Discussion {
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

extension GitHub.Discussion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Category: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: Swift.String
        public var emoji: Swift.String
        public var id: Int64
        public var isAnswerable: Bool
        public var name: Swift.String
        public var repositoryId: Int64
        public var slug: Swift.String
        public var updatedAt: Swift.String
        public var nodeId: Swift.String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: Swift.String,
            emoji: Swift.String,
            id: Int64,
            isAnswerable: Bool,
            name: Swift.String,
            repositoryId: Int64,
            slug: Swift.String,
            updatedAt: Swift.String,
            nodeId: Swift.String? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.emoji = emoji
            self.id = id
            self.isAnswerable = isAnswerable
            self.name = name
            self.repositoryId = repositoryId
            self.slug = slug
            self.updatedAt = updatedAt
            self.nodeId = nodeId
        }
    }
}

extension GitHub.Discussion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reactions: Hashable, Sendable, JSON.Coded {
        @Named("+1")
        public var plusOne: Int64
        @Named("-1")
        public var minusOne: Int64
        public var confused: Int64
        public var eyes: Int64
        public var heart: Int64
        public var hooray: Int64
        public var laugh: Int64
        public var rocket: Int64
        public var totalCount: Int64
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(
            plusOne: Int64,
            minusOne: Int64,
            confused: Int64,
            eyes: Int64,
            heart: Int64,
            hooray: Int64,
            laugh: Int64,
            rocket: Int64,
            totalCount: Int64,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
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

extension GitHub.Discussion {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case locked
        case converting
        case transferring
        case other(Swift.String)
    }
}

extension GitHub.Discussion {
    public enum StateReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case resolved
        case outdated
        case duplicate
        case reopened
        case other(Swift.String)
    }
}

extension GitHub.Discussion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var login: Swift.String
        public var avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var deleted: Bool?
        public var email: Swift.String?
        public var eventsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>?
        public var followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var followingUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>?
        public var gistsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>?
        public var gravatarId: Swift.String?
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var name: Swift.String?
        public var nodeId: Swift.String?
        public var organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var siteAdmin: Bool?
        public var starredUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>?
        public var subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var type: GitHub.Discussion.User.TypeValue?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var userViewType: Swift.String?

        public init(
            id: Int64,
            login: Swift.String,
            avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            deleted: Bool? = nil,
            email: Swift.String? = nil,
            eventsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>? = nil,
            followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            followingUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>? = nil,
            gistsUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>? = nil,
            gravatarId: Swift.String? = nil,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            name: Swift.String? = nil,
            nodeId: Swift.String? = nil,
            organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            siteAdmin: Bool? = nil,
            starredUrl: Coder::Coder.Text<IETF.RFC.`6570`.Template>? = nil,
            subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            type: GitHub.Discussion.User.TypeValue? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            userViewType: Swift.String? = nil
        ) {
            self.id = id
            self.login = login
            self.avatarUrl = avatarUrl
            self.deleted = deleted
            self.email = email
            self.eventsUrl = eventsUrl
            self.followersUrl = followersUrl
            self.followingUrl = followingUrl
            self.gistsUrl = gistsUrl
            self.gravatarId = gravatarId
            self.htmlUrl = htmlUrl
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
