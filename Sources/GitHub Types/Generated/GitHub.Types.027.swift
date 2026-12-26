public import Coder
public import GitHub
public import GitHub_Types_2
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchRestrictionPolicy: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var usersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var teamsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var appsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var users: [GitHub.BranchRestrictionPolicy.Users]
        public var teams: [GitHub.Team]
        public var apps: [GitHub.BranchRestrictionPolicy.Apps]

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            usersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            teamsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            appsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            users: [GitHub.BranchRestrictionPolicy.Users],
            teams: [GitHub.Team],
            apps: [GitHub.BranchRestrictionPolicy.Apps]
        ) {
            self.url = url
            self.usersUrl = usersUrl
            self.teamsUrl = teamsUrl
            self.appsUrl = appsUrl
            self.users = users
            self.teams = teams
            self.apps = apps
        }
    }
}

extension GitHub.BranchRestrictionPolicy.Apps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String?
        public var id: Int64?
        public var nodeId: Swift.String?
        public var url: Swift.String?
        public var reposUrl: Swift.String?
        public var eventsUrl: Swift.String?
        public var hooksUrl: Swift.String?
        public var issuesUrl: Swift.String?
        public var membersUrl: Swift.String?
        public var publicMembersUrl: Swift.String?
        public var avatarUrl: Swift.String?
        public var description: Swift.String?
        public var gravatarId: Swift.String?
        public var htmlUrl: Swift.String?
        public var followersUrl: Swift.String?
        public var followingUrl: Swift.String?
        public var gistsUrl: Swift.String?
        public var starredUrl: Swift.String?
        public var subscriptionsUrl: Swift.String?
        public var organizationsUrl: Swift.String?
        public var receivedEventsUrl: Swift.String?
        public var type: Swift.String?
        public var siteAdmin: Bool?
        public var userViewType: Swift.String?

        public init(
            login: Swift.String? = nil,
            id: Int64? = nil,
            nodeId: Swift.String? = nil,
            url: Swift.String? = nil,
            reposUrl: Swift.String? = nil,
            eventsUrl: Swift.String? = nil,
            hooksUrl: Swift.String? = nil,
            issuesUrl: Swift.String? = nil,
            membersUrl: Swift.String? = nil,
            publicMembersUrl: Swift.String? = nil,
            avatarUrl: Swift.String? = nil,
            description: Swift.String? = nil,
            gravatarId: Swift.String? = nil,
            htmlUrl: Swift.String? = nil,
            followersUrl: Swift.String? = nil,
            followingUrl: Swift.String? = nil,
            gistsUrl: Swift.String? = nil,
            starredUrl: Swift.String? = nil,
            subscriptionsUrl: Swift.String? = nil,
            organizationsUrl: Swift.String? = nil,
            receivedEventsUrl: Swift.String? = nil,
            type: Swift.String? = nil,
            siteAdmin: Bool? = nil,
            userViewType: Swift.String? = nil
        ) {
            self.login = login
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.reposUrl = reposUrl
            self.eventsUrl = eventsUrl
            self.hooksUrl = hooksUrl
            self.issuesUrl = issuesUrl
            self.membersUrl = membersUrl
            self.publicMembersUrl = publicMembersUrl
            self.avatarUrl = avatarUrl
            self.description = description
            self.gravatarId = gravatarId
            self.htmlUrl = htmlUrl
            self.followersUrl = followersUrl
            self.followingUrl = followingUrl
            self.gistsUrl = gistsUrl
            self.starredUrl = starredUrl
            self.subscriptionsUrl = subscriptionsUrl
            self.organizationsUrl = organizationsUrl
            self.receivedEventsUrl = receivedEventsUrl
            self.type = type
            self.siteAdmin = siteAdmin
            self.userViewType = userViewType
        }
    }
}

extension GitHub.BranchRestrictionPolicy.Apps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var metadata: Swift.String?
        public var contents: Swift.String?
        public var issues: Swift.String?
        public var singleFile: Swift.String?

        public init(metadata: Swift.String? = nil, contents: Swift.String? = nil, issues: Swift.String? = nil, singleFile: Swift.String? = nil) {
            self.metadata = metadata
            self.contents = contents
            self.issues = issues
            self.singleFile = singleFile
        }
    }
}

extension GitHub.BranchRestrictionPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Users: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String?
        public var id: Int64?
        public var nodeId: Swift.String?
        public var avatarUrl: Swift.String?
        public var gravatarId: Swift.String?
        public var url: Swift.String?
        public var htmlUrl: Swift.String?
        public var followersUrl: Swift.String?
        public var followingUrl: Swift.String?
        public var gistsUrl: Swift.String?
        public var starredUrl: Swift.String?
        public var subscriptionsUrl: Swift.String?
        public var organizationsUrl: Swift.String?
        public var reposUrl: Swift.String?
        public var eventsUrl: Swift.String?
        public var receivedEventsUrl: Swift.String?
        public var type: Swift.String?
        public var siteAdmin: Bool?
        public var userViewType: Swift.String?

        public init(
            login: Swift.String? = nil,
            id: Int64? = nil,
            nodeId: Swift.String? = nil,
            avatarUrl: Swift.String? = nil,
            gravatarId: Swift.String? = nil,
            url: Swift.String? = nil,
            htmlUrl: Swift.String? = nil,
            followersUrl: Swift.String? = nil,
            followingUrl: Swift.String? = nil,
            gistsUrl: Swift.String? = nil,
            starredUrl: Swift.String? = nil,
            subscriptionsUrl: Swift.String? = nil,
            organizationsUrl: Swift.String? = nil,
            reposUrl: Swift.String? = nil,
            eventsUrl: Swift.String? = nil,
            receivedEventsUrl: Swift.String? = nil,
            type: Swift.String? = nil,
            siteAdmin: Bool? = nil,
            userViewType: Swift.String? = nil
        ) {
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
            self.type = type
            self.siteAdmin = siteAdmin
            self.userViewType = userViewType
        }
    }
}

extension GitHub.BranchRestrictionPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Apps: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var slug: Swift.String?
        public var nodeId: Swift.String?
        public var owner: GitHub.BranchRestrictionPolicy.Apps.Owner?
        public var name: Swift.String?
        public var clientId: Swift.String?
        public var description: Swift.String?
        public var externalUrl: Swift.String?
        public var htmlUrl: Swift.String?
        public var createdAt: Swift.String?
        public var updatedAt: Swift.String?
        public var permissions: GitHub.BranchRestrictionPolicy.Apps.Permissions?
        public var events: [Swift.String]?

        public init(
            id: Int64? = nil,
            slug: Swift.String? = nil,
            nodeId: Swift.String? = nil,
            owner: GitHub.BranchRestrictionPolicy.Apps.Owner? = nil,
            name: Swift.String? = nil,
            clientId: Swift.String? = nil,
            description: Swift.String? = nil,
            externalUrl: Swift.String? = nil,
            htmlUrl: Swift.String? = nil,
            createdAt: Swift.String? = nil,
            updatedAt: Swift.String? = nil,
            permissions: GitHub.BranchRestrictionPolicy.Apps.Permissions? = nil,
            events: [Swift.String]? = nil
        ) {
            self.id = id
            self.slug = slug
            self.nodeId = nodeId
            self.owner = owner
            self.name = name
            self.clientId = clientId
            self.description = description
            self.externalUrl = externalUrl
            self.htmlUrl = htmlUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.permissions = permissions
            self.events = events
        }
    }
}
