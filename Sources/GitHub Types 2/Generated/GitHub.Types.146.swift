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
    public struct TeamOrganization: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String
        public var id: Int64
        public var nodeId: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var eventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var hooksUrl: Swift.String
        public var issuesUrl: Swift.String
        public var membersUrl: Swift.String
        public var publicMembersUrl: Swift.String
        public var avatarUrl: Swift.String
        public var hasOrganizationProjects: Bool
        public var hasRepositoryProjects: Bool
        public var publicRepos: Int64
        public var publicGists: Int64
        public var followers: Int64
        public var following: Int64
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var type: Swift.String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: Swift.String?
        public var name: Swift.String?
        public var company: Swift.String?
        public var blog: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var location: Swift.String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var twitterUsername: Swift.String?
        public var isVerified: Bool?
        public var totalPrivateRepos: Int64?
        public var ownedPrivateRepos: Int64?
        public var privateGists: Int64?
        public var diskUsage: Int64?
        public var collaborators: Int64?
        public var billingEmail: Coder::Coder.Text<Email::Email.Address>?
        public var plan: GitHub.TeamOrganization.Plan?
        public var defaultRepositoryPermission: Swift.String?
        public var membersCanCreateRepositories: Bool?
        public var twoFactorRequirementEnabled: Bool?
        public var membersAllowedRepositoryCreationType: Swift.String?
        public var membersCanCreatePublicRepositories: Bool?
        public var membersCanCreatePrivateRepositories: Bool?
        public var membersCanCreateInternalRepositories: Bool?
        public var membersCanCreatePages: Bool?
        public var membersCanCreatePublicPages: Bool?
        public var membersCanCreatePrivatePages: Bool?
        public var membersCanForkPrivateRepositories: Bool?
        public var webCommitSignoffRequired: Bool?
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            login: Swift.String,
            id: Int64,
            nodeId: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            eventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            hooksUrl: Swift.String,
            issuesUrl: Swift.String,
            membersUrl: Swift.String,
            publicMembersUrl: Swift.String,
            avatarUrl: Swift.String,
            hasOrganizationProjects: Bool,
            hasRepositoryProjects: Bool,
            publicRepos: Int64,
            publicGists: Int64,
            followers: Int64,
            following: Int64,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: Swift.String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: Swift.String? = nil,
            name: Swift.String? = nil,
            company: Swift.String? = nil,
            blog: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            location: Swift.String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            twitterUsername: Swift.String? = nil,
            isVerified: Bool? = nil,
            totalPrivateRepos: Int64? = nil,
            ownedPrivateRepos: Int64? = nil,
            privateGists: Int64? = nil,
            diskUsage: Int64? = nil,
            collaborators: Int64? = nil,
            billingEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            plan: GitHub.TeamOrganization.Plan? = nil,
            defaultRepositoryPermission: Swift.String? = nil,
            membersCanCreateRepositories: Bool? = nil,
            twoFactorRequirementEnabled: Bool? = nil,
            membersAllowedRepositoryCreationType: Swift.String? = nil,
            membersCanCreatePublicRepositories: Bool? = nil,
            membersCanCreatePrivateRepositories: Bool? = nil,
            membersCanCreateInternalRepositories: Bool? = nil,
            membersCanCreatePages: Bool? = nil,
            membersCanCreatePublicPages: Bool? = nil,
            membersCanCreatePrivatePages: Bool? = nil,
            membersCanForkPrivateRepositories: Bool? = nil,
            webCommitSignoffRequired: Bool? = nil,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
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
            self.hasOrganizationProjects = hasOrganizationProjects
            self.hasRepositoryProjects = hasRepositoryProjects
            self.publicRepos = publicRepos
            self.publicGists = publicGists
            self.followers = followers
            self.following = following
            self.htmlUrl = htmlUrl
            self.createdAt = createdAt
            self.type = type
            self.updatedAt = updatedAt
            self.description = description
            self.name = name
            self.company = company
            self.blog = blog
            self.location = location
            self.email = email
            self.twitterUsername = twitterUsername
            self.isVerified = isVerified
            self.totalPrivateRepos = totalPrivateRepos
            self.ownedPrivateRepos = ownedPrivateRepos
            self.privateGists = privateGists
            self.diskUsage = diskUsage
            self.collaborators = collaborators
            self.billingEmail = billingEmail
            self.plan = plan
            self.defaultRepositoryPermission = defaultRepositoryPermission
            self.membersCanCreateRepositories = membersCanCreateRepositories
            self.twoFactorRequirementEnabled = twoFactorRequirementEnabled
            self.membersAllowedRepositoryCreationType = membersAllowedRepositoryCreationType
            self.membersCanCreatePublicRepositories = membersCanCreatePublicRepositories
            self.membersCanCreatePrivateRepositories = membersCanCreatePrivateRepositories
            self.membersCanCreateInternalRepositories = membersCanCreateInternalRepositories
            self.membersCanCreatePages = membersCanCreatePages
            self.membersCanCreatePublicPages = membersCanCreatePublicPages
            self.membersCanCreatePrivatePages = membersCanCreatePrivatePages
            self.membersCanForkPrivateRepositories = membersCanForkPrivateRepositories
            self.webCommitSignoffRequired = webCommitSignoffRequired
            self.archivedAt = archivedAt
        }
    }
}

extension GitHub.TeamOrganization {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plan: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var space: Int64
        public var privateRepos: Int64
        public var filledSeats: Int64?
        public var seats: Int64?

        public init(name: Swift.String, space: Int64, privateRepos: Int64, filledSeats: Int64? = nil, seats: Int64? = nil) {
            self.name = name
            self.space = space
            self.privateRepos = privateRepos
            self.filledSeats = filledSeats
            self.seats = seats
        }
    }
}
