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
    public struct OrganizationFull: Hashable, Sendable, JSON.Coded {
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
        public var type: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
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
        public var plan: GitHub.OrganizationFull.Plan?
        public var defaultRepositoryPermission: Swift.String?
        public var defaultRepositoryBranch: Swift.String?
        public var membersCanCreateRepositories: Bool?
        public var twoFactorRequirementEnabled: Bool?
        public var membersAllowedRepositoryCreationType: Swift.String?
        public var membersCanCreatePublicRepositories: Bool?
        public var membersCanCreatePrivateRepositories: Bool?
        public var membersCanCreateInternalRepositories: Bool?
        public var membersCanCreatePages: Bool?
        public var membersCanCreatePublicPages: Bool?
        public var membersCanCreatePrivatePages: Bool?
        public var membersCanDeleteRepositories: Bool?
        public var membersCanChangeRepoVisibility: Bool?
        public var membersCanInviteOutsideCollaborators: Bool?
        public var membersCanDeleteIssues: Bool?
        public var displayCommenterFullNameSettingEnabled: Bool?
        public var readersCanCreateDiscussions: Bool?
        public var membersCanCreateTeams: Bool?
        public var membersCanViewDependencyInsights: Bool?
        public var membersCanForkPrivateRepositories: Bool?
        public var webCommitSignoffRequired: Bool?
        public var advancedSecurityEnabledForNewRepositories: Bool?
        public var dependabotAlertsEnabledForNewRepositories: Bool?
        public var dependabotSecurityUpdatesEnabledForNewRepositories: Bool?
        public var dependencyGraphEnabledForNewRepositories: Bool?
        public var secretScanningEnabledForNewRepositories: Bool?
        public var secretScanningPushProtectionEnabledForNewRepositories: Bool?
        public var secretScanningPushProtectionCustomLinkEnabled: Bool?
        public var secretScanningPushProtectionCustomLink: Swift.String?
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deployKeysEnabledForRepositories: Bool?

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
            type: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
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
            plan: GitHub.OrganizationFull.Plan? = nil,
            defaultRepositoryPermission: Swift.String? = nil,
            defaultRepositoryBranch: Swift.String? = nil,
            membersCanCreateRepositories: Bool? = nil,
            twoFactorRequirementEnabled: Bool? = nil,
            membersAllowedRepositoryCreationType: Swift.String? = nil,
            membersCanCreatePublicRepositories: Bool? = nil,
            membersCanCreatePrivateRepositories: Bool? = nil,
            membersCanCreateInternalRepositories: Bool? = nil,
            membersCanCreatePages: Bool? = nil,
            membersCanCreatePublicPages: Bool? = nil,
            membersCanCreatePrivatePages: Bool? = nil,
            membersCanDeleteRepositories: Bool? = nil,
            membersCanChangeRepoVisibility: Bool? = nil,
            membersCanInviteOutsideCollaborators: Bool? = nil,
            membersCanDeleteIssues: Bool? = nil,
            displayCommenterFullNameSettingEnabled: Bool? = nil,
            readersCanCreateDiscussions: Bool? = nil,
            membersCanCreateTeams: Bool? = nil,
            membersCanViewDependencyInsights: Bool? = nil,
            membersCanForkPrivateRepositories: Bool? = nil,
            webCommitSignoffRequired: Bool? = nil,
            advancedSecurityEnabledForNewRepositories: Bool? = nil,
            dependabotAlertsEnabledForNewRepositories: Bool? = nil,
            dependabotSecurityUpdatesEnabledForNewRepositories: Bool? = nil,
            dependencyGraphEnabledForNewRepositories: Bool? = nil,
            secretScanningEnabledForNewRepositories: Bool? = nil,
            secretScanningPushProtectionEnabledForNewRepositories: Bool? = nil,
            secretScanningPushProtectionCustomLinkEnabled: Bool? = nil,
            secretScanningPushProtectionCustomLink: Swift.String? = nil,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deployKeysEnabledForRepositories: Bool? = nil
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
            self.type = type
            self.createdAt = createdAt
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
            self.defaultRepositoryBranch = defaultRepositoryBranch
            self.membersCanCreateRepositories = membersCanCreateRepositories
            self.twoFactorRequirementEnabled = twoFactorRequirementEnabled
            self.membersAllowedRepositoryCreationType = membersAllowedRepositoryCreationType
            self.membersCanCreatePublicRepositories = membersCanCreatePublicRepositories
            self.membersCanCreatePrivateRepositories = membersCanCreatePrivateRepositories
            self.membersCanCreateInternalRepositories = membersCanCreateInternalRepositories
            self.membersCanCreatePages = membersCanCreatePages
            self.membersCanCreatePublicPages = membersCanCreatePublicPages
            self.membersCanCreatePrivatePages = membersCanCreatePrivatePages
            self.membersCanDeleteRepositories = membersCanDeleteRepositories
            self.membersCanChangeRepoVisibility = membersCanChangeRepoVisibility
            self.membersCanInviteOutsideCollaborators = membersCanInviteOutsideCollaborators
            self.membersCanDeleteIssues = membersCanDeleteIssues
            self.displayCommenterFullNameSettingEnabled = displayCommenterFullNameSettingEnabled
            self.readersCanCreateDiscussions = readersCanCreateDiscussions
            self.membersCanCreateTeams = membersCanCreateTeams
            self.membersCanViewDependencyInsights = membersCanViewDependencyInsights
            self.membersCanForkPrivateRepositories = membersCanForkPrivateRepositories
            self.webCommitSignoffRequired = webCommitSignoffRequired
            self.advancedSecurityEnabledForNewRepositories = advancedSecurityEnabledForNewRepositories
            self.dependabotAlertsEnabledForNewRepositories = dependabotAlertsEnabledForNewRepositories
            self.dependabotSecurityUpdatesEnabledForNewRepositories = dependabotSecurityUpdatesEnabledForNewRepositories
            self.dependencyGraphEnabledForNewRepositories = dependencyGraphEnabledForNewRepositories
            self.secretScanningEnabledForNewRepositories = secretScanningEnabledForNewRepositories
            self.secretScanningPushProtectionEnabledForNewRepositories = secretScanningPushProtectionEnabledForNewRepositories
            self.secretScanningPushProtectionCustomLinkEnabled = secretScanningPushProtectionCustomLinkEnabled
            self.secretScanningPushProtectionCustomLink = secretScanningPushProtectionCustomLink
            self.archivedAt = archivedAt
            self.deployKeysEnabledForRepositories = deployKeysEnabledForRepositories
        }
    }
}

extension GitHub.OrganizationFull {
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
