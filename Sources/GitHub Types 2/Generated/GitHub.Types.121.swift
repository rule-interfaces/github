public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForkEvent: Hashable, Sendable, JSON.Coded {
        public var action: Swift.String
        public var forkee: GitHub.ForkEvent.Forkee

        public init(action: Swift.String, forkee: GitHub.ForkEvent.Forkee) {
            self.action = action
            self.forkee = forkee
        }
    }
}

extension GitHub.ForkEvent.Forkee.PullRequestCreationPolicy {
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

extension GitHub.ForkEvent.Forkee {
    public enum PullRequestCreationPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case collaboratorsOnly
        case other(Swift.String)
    }
}

extension GitHub.ForkEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Forkee: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var nodeId: Swift.String?
        public var name: Swift.String?
        public var fullName: Swift.String?
        public var `private`: Bool?
        public var owner: GitHub.SimpleUser?
        public var htmlUrl: Swift.String?
        public var description: Swift.String?
        public var fork: Bool?
        public var url: Swift.String?
        public var forksUrl: Swift.String?
        public var keysUrl: Swift.String?
        public var collaboratorsUrl: Swift.String?
        public var teamsUrl: Swift.String?
        public var hooksUrl: Swift.String?
        public var issueEventsUrl: Swift.String?
        public var eventsUrl: Swift.String?
        public var assigneesUrl: Swift.String?
        public var branchesUrl: Swift.String?
        public var tagsUrl: Swift.String?
        public var blobsUrl: Swift.String?
        public var gitTagsUrl: Swift.String?
        public var gitRefsUrl: Swift.String?
        public var treesUrl: Swift.String?
        public var statusesUrl: Swift.String?
        public var languagesUrl: Swift.String?
        public var stargazersUrl: Swift.String?
        public var contributorsUrl: Swift.String?
        public var subscribersUrl: Swift.String?
        public var subscriptionUrl: Swift.String?
        public var commitsUrl: Swift.String?
        public var gitCommitsUrl: Swift.String?
        public var commentsUrl: Swift.String?
        public var issueCommentUrl: Swift.String?
        public var contentsUrl: Swift.String?
        public var compareUrl: Swift.String?
        public var mergesUrl: Swift.String?
        public var archiveUrl: Swift.String?
        public var downloadsUrl: Swift.String?
        public var issuesUrl: Swift.String?
        public var pullsUrl: Swift.String?
        public var milestonesUrl: Swift.String?
        public var notificationsUrl: Swift.String?
        public var labelsUrl: Swift.String?
        public var releasesUrl: Swift.String?
        public var deploymentsUrl: Swift.String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pushedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var gitUrl: Swift.String?
        public var sshUrl: Swift.String?
        public var cloneUrl: Swift.String?
        public var svnUrl: Swift.String?
        public var homepage: Swift.String?
        public var size: Int64?
        public var stargazersCount: Int64?
        public var watchersCount: Int64?
        public var language: Swift.String?
        public var hasIssues: Bool?
        public var hasProjects: Bool?
        public var hasDownloads: Bool?
        public var hasWiki: Bool?
        public var hasPages: Bool?
        public var hasDiscussions: Bool?
        public var hasPullRequests: Bool?
        public var pullRequestCreationPolicy: GitHub.ForkEvent.Forkee.PullRequestCreationPolicy?
        public var forksCount: Int64?
        public var mirrorUrl: Swift.String?
        public var archived: Bool?
        public var disabled: Bool?
        public var openIssuesCount: Int64?
        public var license: GitHub.NullableLicenseSimple?
        public var allowForking: Bool?
        public var isTemplate: Bool?
        public var webCommitSignoffRequired: Bool?
        public var topics: [Swift.String]?
        public var visibility: Swift.String?
        public var forks: Int64?
        public var openIssues: Int64?
        public var watchers: Int64?
        public var defaultBranch: Swift.String?
        public var `public`: Bool?

        public init(
            id: Int64? = nil,
            nodeId: Swift.String? = nil,
            name: Swift.String? = nil,
            fullName: Swift.String? = nil,
            private: Bool? = nil,
            owner: GitHub.SimpleUser? = nil,
            htmlUrl: Swift.String? = nil,
            description: Swift.String? = nil,
            fork: Bool? = nil,
            url: Swift.String? = nil,
            forksUrl: Swift.String? = nil,
            keysUrl: Swift.String? = nil,
            collaboratorsUrl: Swift.String? = nil,
            teamsUrl: Swift.String? = nil,
            hooksUrl: Swift.String? = nil,
            issueEventsUrl: Swift.String? = nil,
            eventsUrl: Swift.String? = nil,
            assigneesUrl: Swift.String? = nil,
            branchesUrl: Swift.String? = nil,
            tagsUrl: Swift.String? = nil,
            blobsUrl: Swift.String? = nil,
            gitTagsUrl: Swift.String? = nil,
            gitRefsUrl: Swift.String? = nil,
            treesUrl: Swift.String? = nil,
            statusesUrl: Swift.String? = nil,
            languagesUrl: Swift.String? = nil,
            stargazersUrl: Swift.String? = nil,
            contributorsUrl: Swift.String? = nil,
            subscribersUrl: Swift.String? = nil,
            subscriptionUrl: Swift.String? = nil,
            commitsUrl: Swift.String? = nil,
            gitCommitsUrl: Swift.String? = nil,
            commentsUrl: Swift.String? = nil,
            issueCommentUrl: Swift.String? = nil,
            contentsUrl: Swift.String? = nil,
            compareUrl: Swift.String? = nil,
            mergesUrl: Swift.String? = nil,
            archiveUrl: Swift.String? = nil,
            downloadsUrl: Swift.String? = nil,
            issuesUrl: Swift.String? = nil,
            pullsUrl: Swift.String? = nil,
            milestonesUrl: Swift.String? = nil,
            notificationsUrl: Swift.String? = nil,
            labelsUrl: Swift.String? = nil,
            releasesUrl: Swift.String? = nil,
            deploymentsUrl: Swift.String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pushedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            gitUrl: Swift.String? = nil,
            sshUrl: Swift.String? = nil,
            cloneUrl: Swift.String? = nil,
            svnUrl: Swift.String? = nil,
            homepage: Swift.String? = nil,
            size: Int64? = nil,
            stargazersCount: Int64? = nil,
            watchersCount: Int64? = nil,
            language: Swift.String? = nil,
            hasIssues: Bool? = nil,
            hasProjects: Bool? = nil,
            hasDownloads: Bool? = nil,
            hasWiki: Bool? = nil,
            hasPages: Bool? = nil,
            hasDiscussions: Bool? = nil,
            hasPullRequests: Bool? = nil,
            pullRequestCreationPolicy: GitHub.ForkEvent.Forkee.PullRequestCreationPolicy? = nil,
            forksCount: Int64? = nil,
            mirrorUrl: Swift.String? = nil,
            archived: Bool? = nil,
            disabled: Bool? = nil,
            openIssuesCount: Int64? = nil,
            license: GitHub.NullableLicenseSimple? = nil,
            allowForking: Bool? = nil,
            isTemplate: Bool? = nil,
            webCommitSignoffRequired: Bool? = nil,
            topics: [Swift.String]? = nil,
            visibility: Swift.String? = nil,
            forks: Int64? = nil,
            openIssues: Int64? = nil,
            watchers: Int64? = nil,
            defaultBranch: Swift.String? = nil,
            public: Bool? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.fullName = fullName
            self.`private` = `private`
            self.owner = owner
            self.htmlUrl = htmlUrl
            self.description = description
            self.fork = fork
            self.url = url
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
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.pushedAt = pushedAt
            self.gitUrl = gitUrl
            self.sshUrl = sshUrl
            self.cloneUrl = cloneUrl
            self.svnUrl = svnUrl
            self.homepage = homepage
            self.size = size
            self.stargazersCount = stargazersCount
            self.watchersCount = watchersCount
            self.language = language
            self.hasIssues = hasIssues
            self.hasProjects = hasProjects
            self.hasDownloads = hasDownloads
            self.hasWiki = hasWiki
            self.hasPages = hasPages
            self.hasDiscussions = hasDiscussions
            self.hasPullRequests = hasPullRequests
            self.pullRequestCreationPolicy = pullRequestCreationPolicy
            self.forksCount = forksCount
            self.mirrorUrl = mirrorUrl
            self.archived = archived
            self.disabled = disabled
            self.openIssuesCount = openIssuesCount
            self.license = license
            self.allowForking = allowForking
            self.isTemplate = isTemplate
            self.webCommitSignoffRequired = webCommitSignoffRequired
            self.topics = topics
            self.visibility = visibility
            self.forks = forks
            self.openIssues = openIssues
            self.watchers = watchers
            self.defaultBranch = defaultBranch
            self.`public` = `public`
        }
    }
}
