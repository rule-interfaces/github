public import Coder
public import Email
import Email_JSON
public import GitHub
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSearchResultItem: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String
        public var id: Int64
        public var nodeId: Swift.String
        public var avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var type: Swift.String
        public var score: Double
        public var followingUrl: Swift.String
        public var gistsUrl: Swift.String
        public var starredUrl: Swift.String
        public var eventsUrl: Swift.String
        public var siteAdmin: Bool
        public var gravatarId: Swift.String?
        public var publicRepos: Int64?
        public var publicGists: Int64?
        public var followers: Int64?
        public var following: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: Swift.String?
        public var bio: Swift.String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var location: Swift.String?
        public var hireable: Bool?
        public var textMatches: [GitHub.UserSearchResultItem.TextMatches]?
        public var blog: Swift.String?
        public var company: Swift.String?
        public var suspendedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var userViewType: Swift.String?

        public init(
            login: Swift.String,
            id: Int64,
            nodeId: Swift.String,
            avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            type: Swift.String,
            score: Double,
            followingUrl: Swift.String,
            gistsUrl: Swift.String,
            starredUrl: Swift.String,
            eventsUrl: Swift.String,
            siteAdmin: Bool,
            gravatarId: Swift.String? = nil,
            publicRepos: Int64? = nil,
            publicGists: Int64? = nil,
            followers: Int64? = nil,
            following: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: Swift.String? = nil,
            bio: Swift.String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            location: Swift.String? = nil,
            hireable: Bool? = nil,
            textMatches: [GitHub.UserSearchResultItem.TextMatches]? = nil,
            blog: Swift.String? = nil,
            company: Swift.String? = nil,
            suspendedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            userViewType: Swift.String? = nil
        ) {
            self.login = login
            self.id = id
            self.nodeId = nodeId
            self.avatarUrl = avatarUrl
            self.url = url
            self.htmlUrl = htmlUrl
            self.followersUrl = followersUrl
            self.subscriptionsUrl = subscriptionsUrl
            self.organizationsUrl = organizationsUrl
            self.reposUrl = reposUrl
            self.receivedEventsUrl = receivedEventsUrl
            self.type = type
            self.score = score
            self.followingUrl = followingUrl
            self.gistsUrl = gistsUrl
            self.starredUrl = starredUrl
            self.eventsUrl = eventsUrl
            self.siteAdmin = siteAdmin
            self.gravatarId = gravatarId
            self.publicRepos = publicRepos
            self.publicGists = publicGists
            self.followers = followers
            self.following = following
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.name = name
            self.bio = bio
            self.email = email
            self.location = location
            self.hireable = hireable
            self.textMatches = textMatches
            self.blog = blog
            self.company = company
            self.suspendedAt = suspendedAt
            self.userViewType = userViewType
        }
    }
}

extension GitHub.UserSearchResultItem.TextMatches {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Matches: Hashable, Sendable, JSON.Coded {
        public var text: Swift.String?
        public var indices: [Int64]?

        public init(text: Swift.String? = nil, indices: [Int64]? = nil) {
            self.text = text
            self.indices = indices
        }
    }
}

extension GitHub.UserSearchResultItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextMatches: Hashable, Sendable, JSON.Coded {
        public var objectUrl: Swift.String?
        public var objectType: Swift.String?
        public var property: Swift.String?
        public var fragment: Swift.String?
        public var matches: [GitHub.UserSearchResultItem.TextMatches.Matches]?

        public init(
            objectUrl: Swift.String? = nil,
            objectType: Swift.String? = nil,
            property: Swift.String? = nil,
            fragment: Swift.String? = nil,
            matches: [GitHub.UserSearchResultItem.TextMatches.Matches]? = nil
        ) {
            self.objectUrl = objectUrl
            self.objectType = objectType
            self.property = property
            self.fragment = fragment
            self.matches = matches
        }
    }
}
