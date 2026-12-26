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
    public struct RepoSearchResultItem: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var name: Swift.String
        public var fullName: Swift.String
        public var `private`: Bool
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var fork: Bool
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var pushedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var size: Int64
        public var stargazersCount: Int64
        public var watchersCount: Int64
        public var forksCount: Int64
        public var openIssuesCount: Int64
        public var defaultBranch: Swift.String
        public var score: Double
        public var forksUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var keysUrl: Swift.String
        public var collaboratorsUrl: Swift.String
        public var teamsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var hooksUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var issueEventsUrl: Swift.String
        public var eventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var assigneesUrl: Swift.String
        public var branchesUrl: Swift.String
        public var tagsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var blobsUrl: Swift.String
        public var gitTagsUrl: Swift.String
        public var gitRefsUrl: Swift.String
        public var treesUrl: Swift.String
        public var statusesUrl: Swift.String
        public var languagesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var stargazersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var contributorsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var subscribersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var subscriptionUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var commitsUrl: Swift.String
        public var gitCommitsUrl: Swift.String
        public var commentsUrl: Swift.String
        public var issueCommentUrl: Swift.String
        public var contentsUrl: Swift.String
        public var compareUrl: Swift.String
        public var mergesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var archiveUrl: Swift.String
        public var downloadsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var issuesUrl: Swift.String
        public var pullsUrl: Swift.String
        public var milestonesUrl: Swift.String
        public var notificationsUrl: Swift.String
        public var labelsUrl: Swift.String
        public var releasesUrl: Swift.String
        public var deploymentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var gitUrl: Swift.String
        public var sshUrl: Swift.String
        public var cloneUrl: Swift.String
        public var svnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var forks: Int64
        public var openIssues: Int64
        public var watchers: Int64
        public var hasIssues: Bool
        public var hasProjects: Bool
        public var hasPages: Bool
        public var hasWiki: Bool
        public var hasDownloads: Bool
        public var archived: Bool
        public var disabled: Bool
        public var owner: GitHub.NullableSimpleUser?
        public var description: Swift.String?
        public var homepage: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var language: Swift.String?
        public var masterBranch: Swift.String?
        public var topics: [Swift.String]?
        public var mirrorUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var hasDiscussions: Bool?
        public var hasPullRequests: Bool?
        public var pullRequestCreationPolicy: GitHub.RepoSearchResultItem.PullRequestCreationPolicy?
        public var visibility: Swift.String?
        public var license: GitHub.NullableLicenseSimple?
        public var permissions: GitHub.RepoSearchResultItem.Permissions?
        public var textMatches: [GitHub.RepoSearchResultItem.TextMatches]?
        public var tempCloneToken: Swift.String?
        public var allowMergeCommit: Bool?
        public var allowSquashMerge: Bool?
        public var allowRebaseMerge: Bool?
        public var allowAutoMerge: Bool?
        public var deleteBranchOnMerge: Bool?
        public var allowForking: Bool?
        public var isTemplate: Bool?
        public var webCommitSignoffRequired: Bool?

        public init(
            id: Int64,
            nodeId: Swift.String,
            name: Swift.String,
            fullName: Swift.String,
            private: Bool,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            fork: Bool,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            pushedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            size: Int64,
            stargazersCount: Int64,
            watchersCount: Int64,
            forksCount: Int64,
            openIssuesCount: Int64,
            defaultBranch: Swift.String,
            score: Double,
            forksUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            keysUrl: Swift.String,
            collaboratorsUrl: Swift.String,
            teamsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            hooksUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            issueEventsUrl: Swift.String,
            eventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            assigneesUrl: Swift.String,
            branchesUrl: Swift.String,
            tagsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            blobsUrl: Swift.String,
            gitTagsUrl: Swift.String,
            gitRefsUrl: Swift.String,
            treesUrl: Swift.String,
            statusesUrl: Swift.String,
            languagesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            stargazersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            contributorsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            subscribersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            subscriptionUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            commitsUrl: Swift.String,
            gitCommitsUrl: Swift.String,
            commentsUrl: Swift.String,
            issueCommentUrl: Swift.String,
            contentsUrl: Swift.String,
            compareUrl: Swift.String,
            mergesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            archiveUrl: Swift.String,
            downloadsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            issuesUrl: Swift.String,
            pullsUrl: Swift.String,
            milestonesUrl: Swift.String,
            notificationsUrl: Swift.String,
            labelsUrl: Swift.String,
            releasesUrl: Swift.String,
            deploymentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            gitUrl: Swift.String,
            sshUrl: Swift.String,
            cloneUrl: Swift.String,
            svnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            forks: Int64,
            openIssues: Int64,
            watchers: Int64,
            hasIssues: Bool,
            hasProjects: Bool,
            hasPages: Bool,
            hasWiki: Bool,
            hasDownloads: Bool,
            archived: Bool,
            disabled: Bool,
            owner: GitHub.NullableSimpleUser? = nil,
            description: Swift.String? = nil,
            homepage: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            language: Swift.String? = nil,
            masterBranch: Swift.String? = nil,
            topics: [Swift.String]? = nil,
            mirrorUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            hasDiscussions: Bool? = nil,
            hasPullRequests: Bool? = nil,
            pullRequestCreationPolicy: GitHub.RepoSearchResultItem.PullRequestCreationPolicy? = nil,
            visibility: Swift.String? = nil,
            license: GitHub.NullableLicenseSimple? = nil,
            permissions: GitHub.RepoSearchResultItem.Permissions? = nil,
            textMatches: [GitHub.RepoSearchResultItem.TextMatches]? = nil,
            tempCloneToken: Swift.String? = nil,
            allowMergeCommit: Bool? = nil,
            allowSquashMerge: Bool? = nil,
            allowRebaseMerge: Bool? = nil,
            allowAutoMerge: Bool? = nil,
            deleteBranchOnMerge: Bool? = nil,
            allowForking: Bool? = nil,
            isTemplate: Bool? = nil,
            webCommitSignoffRequired: Bool? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.fullName = fullName
            self.`private` = `private`
            self.htmlUrl = htmlUrl
            self.fork = fork
            self.url = url
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.pushedAt = pushedAt
            self.size = size
            self.stargazersCount = stargazersCount
            self.watchersCount = watchersCount
            self.forksCount = forksCount
            self.openIssuesCount = openIssuesCount
            self.defaultBranch = defaultBranch
            self.score = score
            self.forksUrl = forksUrl
            self.keysUrl = keysUrl
            self.collaboratorsUrl = collaboratorsUrl
            self.teamsUrl = teamsUrl
            self.hooksUrl = hooksUrl
            self.issueEventsUrl = issueEventsUrl
            self.eventsUrl = eventsUrl
            self.assigneesUrl = assigneesUrl
            self.branchesUrl = branchesUrl
            self.tagsUrl = tagsUrl
            self.blobsUrl = blobsUrl
            self.gitTagsUrl = gitTagsUrl
            self.gitRefsUrl = gitRefsUrl
            self.treesUrl = treesUrl
            self.statusesUrl = statusesUrl
            self.languagesUrl = languagesUrl
            self.stargazersUrl = stargazersUrl
            self.contributorsUrl = contributorsUrl
            self.subscribersUrl = subscribersUrl
            self.subscriptionUrl = subscriptionUrl
            self.commitsUrl = commitsUrl
            self.gitCommitsUrl = gitCommitsUrl
            self.commentsUrl = commentsUrl
            self.issueCommentUrl = issueCommentUrl
            self.contentsUrl = contentsUrl
            self.compareUrl = compareUrl
            self.mergesUrl = mergesUrl
            self.archiveUrl = archiveUrl
            self.downloadsUrl = downloadsUrl
            self.issuesUrl = issuesUrl
            self.pullsUrl = pullsUrl
            self.milestonesUrl = milestonesUrl
            self.notificationsUrl = notificationsUrl
            self.labelsUrl = labelsUrl
            self.releasesUrl = releasesUrl
            self.deploymentsUrl = deploymentsUrl
            self.gitUrl = gitUrl
            self.sshUrl = sshUrl
            self.cloneUrl = cloneUrl
            self.svnUrl = svnUrl
            self.forks = forks
            self.openIssues = openIssues
            self.watchers = watchers
            self.hasIssues = hasIssues
            self.hasProjects = hasProjects
            self.hasPages = hasPages
            self.hasWiki = hasWiki
            self.hasDownloads = hasDownloads
            self.archived = archived
            self.disabled = disabled
            self.owner = owner
            self.description = description
            self.homepage = homepage
            self.language = language
            self.masterBranch = masterBranch
            self.topics = topics
            self.mirrorUrl = mirrorUrl
            self.hasDiscussions = hasDiscussions
            self.hasPullRequests = hasPullRequests
            self.pullRequestCreationPolicy = pullRequestCreationPolicy
            self.visibility = visibility
            self.license = license
            self.permissions = permissions
            self.textMatches = textMatches
            self.tempCloneToken = tempCloneToken
            self.allowMergeCommit = allowMergeCommit
            self.allowSquashMerge = allowSquashMerge
            self.allowRebaseMerge = allowRebaseMerge
            self.allowAutoMerge = allowAutoMerge
            self.deleteBranchOnMerge = deleteBranchOnMerge
            self.allowForking = allowForking
            self.isTemplate = isTemplate
            self.webCommitSignoffRequired = webCommitSignoffRequired
        }
    }
}

extension GitHub.RepoSearchResultItem.PullRequestCreationPolicy {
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

extension GitHub.RepoSearchResultItem.TextMatches {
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

extension GitHub.RepoSearchResultItem {
    public enum PullRequestCreationPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case collaboratorsOnly
        case other(Swift.String)
    }
}

extension GitHub.RepoSearchResultItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var admin: Bool
        public var push: Bool
        public var pull: Bool
        public var maintain: Bool?
        public var triage: Bool?

        public init(admin: Bool, push: Bool, pull: Bool, maintain: Bool? = nil, triage: Bool? = nil) {
            self.admin = admin
            self.push = push
            self.pull = pull
            self.maintain = maintain
            self.triage = triage
        }
    }
}

extension GitHub.RepoSearchResultItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextMatches: Hashable, Sendable, JSON.Coded {
        public var objectUrl: Swift.String?
        public var objectType: Swift.String?
        public var property: Swift.String?
        public var fragment: Swift.String?
        public var matches: [GitHub.RepoSearchResultItem.TextMatches.Matches]?

        public init(
            objectUrl: Swift.String? = nil,
            objectType: Swift.String? = nil,
            property: Swift.String? = nil,
            fragment: Swift.String? = nil,
            matches: [GitHub.RepoSearchResultItem.TextMatches.Matches]? = nil
        ) {
            self.objectUrl = objectUrl
            self.objectType = objectType
            self.property = property
            self.fragment = fragment
            self.matches = matches
        }
    }
}
