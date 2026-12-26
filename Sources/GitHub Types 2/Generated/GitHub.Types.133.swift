public import Coder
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
    public struct NullableMinimalRepository: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var name: Swift.String
        public var fullName: Swift.String
        public var owner: GitHub.SimpleUser
        public var `private`: Bool
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var fork: Bool
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var archiveUrl: Swift.String
        public var assigneesUrl: Swift.String
        public var blobsUrl: Swift.String
        public var branchesUrl: Swift.String
        public var collaboratorsUrl: Swift.String
        public var commentsUrl: Swift.String
        public var commitsUrl: Swift.String
        public var compareUrl: Swift.String
        public var contentsUrl: Swift.String
        public var contributorsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var deploymentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var downloadsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var eventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var forksUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var gitCommitsUrl: Swift.String
        public var gitRefsUrl: Swift.String
        public var gitTagsUrl: Swift.String
        public var issueCommentUrl: Swift.String
        public var issueEventsUrl: Swift.String
        public var issuesUrl: Swift.String
        public var keysUrl: Swift.String
        public var labelsUrl: Swift.String
        public var languagesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var mergesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var milestonesUrl: Swift.String
        public var notificationsUrl: Swift.String
        public var pullsUrl: Swift.String
        public var releasesUrl: Swift.String
        public var stargazersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var statusesUrl: Swift.String
        public var subscribersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var subscriptionUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var tagsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var teamsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var treesUrl: Swift.String
        public var hooksUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var description: Swift.String?
        public var gitUrl: Swift.String?
        public var sshUrl: Swift.String?
        public var cloneUrl: Swift.String?
        public var mirrorUrl: Swift.String?
        public var svnUrl: Swift.String?
        public var homepage: Swift.String?
        public var language: Swift.String?
        public var forksCount: Int64?
        public var stargazersCount: Int64?
        public var watchersCount: Int64?
        public var size: Int64?
        public var defaultBranch: Swift.String?
        public var openIssuesCount: Int64?
        public var isTemplate: Bool?
        public var topics: [Swift.String]?
        public var hasIssues: Bool?
        public var hasProjects: Bool?
        public var hasWiki: Bool?
        public var hasPages: Bool?
        public var hasDownloads: Bool?
        public var hasDiscussions: Bool?
        public var hasPullRequests: Bool?
        public var pullRequestCreationPolicy: GitHub.NullableMinimalRepository.PullRequestCreationPolicy?
        public var archived: Bool?
        public var disabled: Bool?
        public var visibility: Swift.String?
        public var pushedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var permissions: GitHub.NullableMinimalRepository.Permissions?
        public var roleName: Swift.String?
        public var tempCloneToken: Swift.String?
        public var deleteBranchOnMerge: Bool?
        public var subscribersCount: Int64?
        public var networkCount: Int64?
        public var codeOfConduct: GitHub.CodeOfConduct?
        public var license: GitHub.NullableMinimalRepository.License?
        public var forks: Int64?
        public var openIssues: Int64?
        public var watchers: Int64?
        public var allowForking: Bool?
        public var webCommitSignoffRequired: Bool?
        public var securityAndAnalysis: GitHub.SecurityAndAnalysis?
        public var customProperties: JSON?

        public init(
            id: Int64,
            nodeId: Swift.String,
            name: Swift.String,
            fullName: Swift.String,
            owner: GitHub.SimpleUser,
            private: Bool,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            fork: Bool,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            archiveUrl: Swift.String,
            assigneesUrl: Swift.String,
            blobsUrl: Swift.String,
            branchesUrl: Swift.String,
            collaboratorsUrl: Swift.String,
            commentsUrl: Swift.String,
            commitsUrl: Swift.String,
            compareUrl: Swift.String,
            contentsUrl: Swift.String,
            contributorsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            deploymentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            downloadsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            eventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            forksUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            gitCommitsUrl: Swift.String,
            gitRefsUrl: Swift.String,
            gitTagsUrl: Swift.String,
            issueCommentUrl: Swift.String,
            issueEventsUrl: Swift.String,
            issuesUrl: Swift.String,
            keysUrl: Swift.String,
            labelsUrl: Swift.String,
            languagesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            mergesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            milestonesUrl: Swift.String,
            notificationsUrl: Swift.String,
            pullsUrl: Swift.String,
            releasesUrl: Swift.String,
            stargazersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            statusesUrl: Swift.String,
            subscribersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            subscriptionUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            tagsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            teamsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            treesUrl: Swift.String,
            hooksUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            description: Swift.String? = nil,
            gitUrl: Swift.String? = nil,
            sshUrl: Swift.String? = nil,
            cloneUrl: Swift.String? = nil,
            mirrorUrl: Swift.String? = nil,
            svnUrl: Swift.String? = nil,
            homepage: Swift.String? = nil,
            language: Swift.String? = nil,
            forksCount: Int64? = nil,
            stargazersCount: Int64? = nil,
            watchersCount: Int64? = nil,
            size: Int64? = nil,
            defaultBranch: Swift.String? = nil,
            openIssuesCount: Int64? = nil,
            isTemplate: Bool? = nil,
            topics: [Swift.String]? = nil,
            hasIssues: Bool? = nil,
            hasProjects: Bool? = nil,
            hasWiki: Bool? = nil,
            hasPages: Bool? = nil,
            hasDownloads: Bool? = nil,
            hasDiscussions: Bool? = nil,
            hasPullRequests: Bool? = nil,
            pullRequestCreationPolicy: GitHub.NullableMinimalRepository.PullRequestCreationPolicy? = nil,
            archived: Bool? = nil,
            disabled: Bool? = nil,
            visibility: Swift.String? = nil,
            pushedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            permissions: GitHub.NullableMinimalRepository.Permissions? = nil,
            roleName: Swift.String? = nil,
            tempCloneToken: Swift.String? = nil,
            deleteBranchOnMerge: Bool? = nil,
            subscribersCount: Int64? = nil,
            networkCount: Int64? = nil,
            codeOfConduct: GitHub.CodeOfConduct? = nil,
            license: GitHub.NullableMinimalRepository.License? = nil,
            forks: Int64? = nil,
            openIssues: Int64? = nil,
            watchers: Int64? = nil,
            allowForking: Bool? = nil,
            webCommitSignoffRequired: Bool? = nil,
            securityAndAnalysis: GitHub.SecurityAndAnalysis? = nil,
            customProperties: JSON? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.fullName = fullName
            self.owner = owner
            self.`private` = `private`
            self.htmlUrl = htmlUrl
            self.fork = fork
            self.url = url
            self.archiveUrl = archiveUrl
            self.assigneesUrl = assigneesUrl
            self.blobsUrl = blobsUrl
            self.branchesUrl = branchesUrl
            self.collaboratorsUrl = collaboratorsUrl
            self.commentsUrl = commentsUrl
            self.commitsUrl = commitsUrl
            self.compareUrl = compareUrl
            self.contentsUrl = contentsUrl
            self.contributorsUrl = contributorsUrl
            self.deploymentsUrl = deploymentsUrl
            self.downloadsUrl = downloadsUrl
            self.eventsUrl = eventsUrl
            self.forksUrl = forksUrl
            self.gitCommitsUrl = gitCommitsUrl
            self.gitRefsUrl = gitRefsUrl
            self.gitTagsUrl = gitTagsUrl
            self.issueCommentUrl = issueCommentUrl
            self.issueEventsUrl = issueEventsUrl
            self.issuesUrl = issuesUrl
            self.keysUrl = keysUrl
            self.labelsUrl = labelsUrl
            self.languagesUrl = languagesUrl
            self.mergesUrl = mergesUrl
            self.milestonesUrl = milestonesUrl
            self.notificationsUrl = notificationsUrl
            self.pullsUrl = pullsUrl
            self.releasesUrl = releasesUrl
            self.stargazersUrl = stargazersUrl
            self.statusesUrl = statusesUrl
            self.subscribersUrl = subscribersUrl
            self.subscriptionUrl = subscriptionUrl
            self.tagsUrl = tagsUrl
            self.teamsUrl = teamsUrl
            self.treesUrl = treesUrl
            self.hooksUrl = hooksUrl
            self.description = description
            self.gitUrl = gitUrl
            self.sshUrl = sshUrl
            self.cloneUrl = cloneUrl
            self.mirrorUrl = mirrorUrl
            self.svnUrl = svnUrl
            self.homepage = homepage
            self.language = language
            self.forksCount = forksCount
            self.stargazersCount = stargazersCount
            self.watchersCount = watchersCount
            self.size = size
            self.defaultBranch = defaultBranch
            self.openIssuesCount = openIssuesCount
            self.isTemplate = isTemplate
            self.topics = topics
            self.hasIssues = hasIssues
            self.hasProjects = hasProjects
            self.hasWiki = hasWiki
            self.hasPages = hasPages
            self.hasDownloads = hasDownloads
            self.hasDiscussions = hasDiscussions
            self.hasPullRequests = hasPullRequests
            self.pullRequestCreationPolicy = pullRequestCreationPolicy
            self.archived = archived
            self.disabled = disabled
            self.visibility = visibility
            self.pushedAt = pushedAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.permissions = permissions
            self.roleName = roleName
            self.tempCloneToken = tempCloneToken
            self.deleteBranchOnMerge = deleteBranchOnMerge
            self.subscribersCount = subscribersCount
            self.networkCount = networkCount
            self.codeOfConduct = codeOfConduct
            self.license = license
            self.forks = forks
            self.openIssues = openIssues
            self.watchers = watchers
            self.allowForking = allowForking
            self.webCommitSignoffRequired = webCommitSignoffRequired
            self.securityAndAnalysis = securityAndAnalysis
            self.customProperties = customProperties
        }
    }
}

extension GitHub.NullableMinimalRepository.PullRequestCreationPolicy {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "collaborators_only": .collaboratorsOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .collaboratorsOnly: "collaborators_only"
        case .other(let value): value
        }
    }
}

extension GitHub.NullableMinimalRepository {
    public enum PullRequestCreationPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case collaboratorsOnly
        case other(Swift.String)
    }
}

extension GitHub.NullableMinimalRepository {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var admin: Bool?
        public var maintain: Bool?
        public var push: Bool?
        public var triage: Bool?
        public var pull: Bool?

        public init(admin: Bool? = nil, maintain: Bool? = nil, push: Bool? = nil, triage: Bool? = nil, pull: Bool? = nil) {
            self.admin = admin
            self.maintain = maintain
            self.push = push
            self.triage = triage
            self.pull = pull
        }
    }
}

extension GitHub.NullableMinimalRepository {
    @Coded(keys: .snake, nulls: .omitted)
    public struct License: Hashable, Sendable, JSON.Coded {
        public var key: Swift.String?
        public var name: Swift.String?
        public var spdxId: Swift.String?
        public var url: Swift.String?
        public var nodeId: Swift.String?

        public init(key: Swift.String? = nil, name: Swift.String? = nil, spdxId: Swift.String? = nil, url: Swift.String? = nil, nodeId: Swift.String? = nil) {
            self.key = key
            self.name = name
            self.spdxId = spdxId
            self.url = url
            self.nodeId = nodeId
        }
    }
}
