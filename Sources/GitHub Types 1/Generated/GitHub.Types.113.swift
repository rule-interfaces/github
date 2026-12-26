public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contributor: Hashable, Sendable, JSON.Coded {
        public var type: Swift.String
        public var contributions: Int64
        public var login: Swift.String?
        public var id: Int64?
        public var nodeId: Swift.String?
        public var avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var gravatarId: Swift.String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var followingUrl: Swift.String?
        public var gistsUrl: Swift.String?
        public var starredUrl: Swift.String?
        public var subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var eventsUrl: Swift.String?
        public var receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var siteAdmin: Bool?
        public var email: Swift.String?
        public var name: Swift.String?
        public var userViewType: Swift.String?

        public init(
            type: Swift.String,
            contributions: Int64,
            login: Swift.String? = nil,
            id: Int64? = nil,
            nodeId: Swift.String? = nil,
            avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            gravatarId: Swift.String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            followingUrl: Swift.String? = nil,
            gistsUrl: Swift.String? = nil,
            starredUrl: Swift.String? = nil,
            subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            eventsUrl: Swift.String? = nil,
            receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            siteAdmin: Bool? = nil,
            email: Swift.String? = nil,
            name: Swift.String? = nil,
            userViewType: Swift.String? = nil
        ) {
            self.type = type
            self.contributions = contributions
            self.login = login
            self.id = id
            self.nodeId = nodeId
            self.avatarUrl = avatarUrl
            self.gravatarId = gravatarId
            self.url = url
            self.htmlUrl = htmlUrl
            self.followersUrl = followersUrl
            self.followingUrl = followingUrl
            self.gistsUrl = gistsUrl
            self.starredUrl = starredUrl
            self.subscriptionsUrl = subscriptionsUrl
            self.organizationsUrl = organizationsUrl
            self.reposUrl = reposUrl
            self.eventsUrl = eventsUrl
            self.receivedEventsUrl = receivedEventsUrl
            self.siteAdmin = siteAdmin
            self.email = email
            self.name = name
            self.userViewType = userViewType
        }
    }
}
