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
    public struct PrivateUser: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String
        public var id: Int64
        public var nodeId: Swift.String
        public var avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var followingUrl: Swift.String
        public var gistsUrl: Swift.String
        public var starredUrl: Swift.String
        public var subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var eventsUrl: Swift.String
        public var receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var type: Swift.String
        public var siteAdmin: Bool
        public var publicRepos: Int64
        public var publicGists: Int64
        public var followers: Int64
        public var following: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var privateGists: Int64
        public var totalPrivateRepos: Int64
        public var ownedPrivateRepos: Int64
        public var diskUsage: Int64
        public var collaborators: Int64
        public var twoFactorAuthentication: Bool
        public var userViewType: Swift.String?
        public var gravatarId: Swift.String?
        public var name: Swift.String?
        public var company: Swift.String?
        public var blog: Swift.String?
        public var location: Swift.String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var notificationEmail: Coder::Coder.Text<Email::Email.Address>?
        public var hireable: Bool?
        public var bio: Swift.String?
        public var twitterUsername: Swift.String?
        public var plan: GitHub.PrivateUser.Plan?
        public var businessPlus: Bool?
        public var ldapDn: Swift.String?

        public init(
            login: Swift.String,
            id: Int64,
            nodeId: Swift.String,
            avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            followersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            followingUrl: Swift.String,
            gistsUrl: Swift.String,
            starredUrl: Swift.String,
            subscriptionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            organizationsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            eventsUrl: Swift.String,
            receivedEventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            type: Swift.String,
            siteAdmin: Bool,
            publicRepos: Int64,
            publicGists: Int64,
            followers: Int64,
            following: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            privateGists: Int64,
            totalPrivateRepos: Int64,
            ownedPrivateRepos: Int64,
            diskUsage: Int64,
            collaborators: Int64,
            twoFactorAuthentication: Bool,
            userViewType: Swift.String? = nil,
            gravatarId: Swift.String? = nil,
            name: Swift.String? = nil,
            company: Swift.String? = nil,
            blog: Swift.String? = nil,
            location: Swift.String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            notificationEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            hireable: Bool? = nil,
            bio: Swift.String? = nil,
            twitterUsername: Swift.String? = nil,
            plan: GitHub.PrivateUser.Plan? = nil,
            businessPlus: Bool? = nil,
            ldapDn: Swift.String? = nil
        ) {
            self.login = login
            self.id = id
            self.nodeId = nodeId
            self.avatarUrl = avatarUrl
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
            self.type = type
            self.siteAdmin = siteAdmin
            self.publicRepos = publicRepos
            self.publicGists = publicGists
            self.followers = followers
            self.following = following
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.privateGists = privateGists
            self.totalPrivateRepos = totalPrivateRepos
            self.ownedPrivateRepos = ownedPrivateRepos
            self.diskUsage = diskUsage
            self.collaborators = collaborators
            self.twoFactorAuthentication = twoFactorAuthentication
            self.userViewType = userViewType
            self.gravatarId = gravatarId
            self.name = name
            self.company = company
            self.blog = blog
            self.location = location
            self.email = email
            self.notificationEmail = notificationEmail
            self.hireable = hireable
            self.bio = bio
            self.twitterUsername = twitterUsername
            self.plan = plan
            self.businessPlus = businessPlus
            self.ldapDn = ldapDn
        }
    }
}

extension GitHub.PrivateUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plan: Hashable, Sendable, JSON.Coded {
        public var collaborators: Int64
        public var name: Swift.String
        public var space: Int64
        public var privateRepos: Int64

        public init(collaborators: Int64, name: Swift.String, space: Int64, privateRepos: Int64) {
            self.collaborators = collaborators
            self.name = name
            self.space = space
            self.privateRepos = privateRepos
        }
    }
}
