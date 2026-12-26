public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FullRepository: Hashable, Sendable, JSON.Coded {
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
        public var gitUrl: Swift.String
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
        public var sshUrl: Swift.String
        public var stargazersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var statusesUrl: Swift.String
        public var subscribersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var subscriptionUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var tagsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var teamsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var treesUrl: Swift.String
        public var cloneUrl: Swift.String
        public var hooksUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var svnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var forksCount: Int64
        public var stargazersCount: Int64
        public var watchersCount: Int64
        public var size: Int64
        public var defaultBranch: Swift.String
        public var openIssuesCount: Int64
        public var hasIssues: Bool
        public var hasProjects: Bool
        public var hasWiki: Bool
        public var hasPages: Bool
        public var archived: Bool
        public var disabled: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var subscribersCount: Int64
        public var networkCount: Int64
        public var forks: Int64
        public var openIssues: Int64
        public var watchers: Int64
        public var description: Swift.String?
        public var mirrorUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var homepage: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var language: Swift.String?
        public var isTemplate: Bool?
        public var topics: [Swift.String]?
        public var hasDownloads: Bool?
        public var hasDiscussions: Bool?
        public var hasPullRequests: Bool?
        public var pullRequestCreationPolicy: GitHub.FullRepository.PullRequestCreationPolicy?
        public var visibility: Swift.String?
        public var pushedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var permissions: GitHub.FullRepository.Permissions?
        public var allowRebaseMerge: Bool?
        public var templateRepository: GitHub.NullableRepository?
        public var tempCloneToken: Swift.String?
        public var allowSquashMerge: Bool?
        public var allowAutoMerge: Bool?
        public var deleteBranchOnMerge: Bool?
        public var allowMergeCommit: Bool?
        public var allowUpdateBranch: Bool?
        public var useSquashPrTitleAsDefault: Bool?
        public var squashMergeCommitTitle: GitHub.FullRepository.SquashMergeCommitTitle?
        public var squashMergeCommitMessage: GitHub.FullRepository.SquashMergeCommitMessage?
        public var mergeCommitTitle: GitHub.FullRepository.MergeCommitTitle?
        public var mergeCommitMessage: GitHub.FullRepository.MergeCommitMessage?
        public var allowForking: Bool?
        public var webCommitSignoffRequired: Bool?
        public var license: GitHub.NullableLicenseSimple?
        public var organization: GitHub.NullableSimpleUser?
        public var parent: GitHub.Repository?
        public var source: GitHub.Repository?
        public var masterBranch: Swift.String?
        public var anonymousAccessEnabled: Bool?
        public var codeOfConduct: GitHub.CodeOfConductSimple?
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
            gitUrl: Swift.String,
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
            sshUrl: Swift.String,
            stargazersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            statusesUrl: Swift.String,
            subscribersUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            subscriptionUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            tagsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            teamsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            treesUrl: Swift.String,
            cloneUrl: Swift.String,
            hooksUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            svnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            forksCount: Int64,
            stargazersCount: Int64,
            watchersCount: Int64,
            size: Int64,
            defaultBranch: Swift.String,
            openIssuesCount: Int64,
            hasIssues: Bool,
            hasProjects: Bool,
            hasWiki: Bool,
            hasPages: Bool,
            archived: Bool,
            disabled: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            subscribersCount: Int64,
            networkCount: Int64,
            forks: Int64,
            openIssues: Int64,
            watchers: Int64,
            description: Swift.String? = nil,
            mirrorUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            homepage: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            language: Swift.String? = nil,
            isTemplate: Bool? = nil,
            topics: [Swift.String]? = nil,
            hasDownloads: Bool? = nil,
            hasDiscussions: Bool? = nil,
            hasPullRequests: Bool? = nil,
            pullRequestCreationPolicy: GitHub.FullRepository.PullRequestCreationPolicy? = nil,
            visibility: Swift.String? = nil,
            pushedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            permissions: GitHub.FullRepository.Permissions? = nil,
            allowRebaseMerge: Bool? = nil,
            templateRepository: GitHub.NullableRepository? = nil,
            tempCloneToken: Swift.String? = nil,
            allowSquashMerge: Bool? = nil,
            allowAutoMerge: Bool? = nil,
            deleteBranchOnMerge: Bool? = nil,
            allowMergeCommit: Bool? = nil,
            allowUpdateBranch: Bool? = nil,
            useSquashPrTitleAsDefault: Bool? = nil,
            squashMergeCommitTitle: GitHub.FullRepository.SquashMergeCommitTitle? = nil,
            squashMergeCommitMessage: GitHub.FullRepository.SquashMergeCommitMessage? = nil,
            mergeCommitTitle: GitHub.FullRepository.MergeCommitTitle? = nil,
            mergeCommitMessage: GitHub.FullRepository.MergeCommitMessage? = nil,
            allowForking: Bool? = nil,
            webCommitSignoffRequired: Bool? = nil,
            license: GitHub.NullableLicenseSimple? = nil,
            organization: GitHub.NullableSimpleUser? = nil,
            parent: GitHub.Repository? = nil,
            source: GitHub.Repository? = nil,
            masterBranch: Swift.String? = nil,
            anonymousAccessEnabled: Bool? = nil,
            codeOfConduct: GitHub.CodeOfConductSimple? = nil,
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
            self.gitUrl = gitUrl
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
            self.sshUrl = sshUrl
            self.stargazersUrl = stargazersUrl
            self.statusesUrl = statusesUrl
            self.subscribersUrl = subscribersUrl
            self.subscriptionUrl = subscriptionUrl
            self.tagsUrl = tagsUrl
            self.teamsUrl = teamsUrl
            self.treesUrl = treesUrl
            self.cloneUrl = cloneUrl
            self.hooksUrl = hooksUrl
            self.svnUrl = svnUrl
            self.forksCount = forksCount
            self.stargazersCount = stargazersCount
            self.watchersCount = watchersCount
            self.size = size
            self.defaultBranch = defaultBranch
            self.openIssuesCount = openIssuesCount
            self.hasIssues = hasIssues
            self.hasProjects = hasProjects
            self.hasWiki = hasWiki
            self.hasPages = hasPages
            self.archived = archived
            self.disabled = disabled
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.subscribersCount = subscribersCount
            self.networkCount = networkCount
            self.forks = forks
            self.openIssues = openIssues
            self.watchers = watchers
            self.description = description
            self.mirrorUrl = mirrorUrl
            self.homepage = homepage
            self.language = language
            self.isTemplate = isTemplate
            self.topics = topics
            self.hasDownloads = hasDownloads
            self.hasDiscussions = hasDiscussions
            self.hasPullRequests = hasPullRequests
            self.pullRequestCreationPolicy = pullRequestCreationPolicy
            self.visibility = visibility
            self.pushedAt = pushedAt
            self.permissions = permissions
            self.allowRebaseMerge = allowRebaseMerge
            self.templateRepository = templateRepository
            self.tempCloneToken = tempCloneToken
            self.allowSquashMerge = allowSquashMerge
            self.allowAutoMerge = allowAutoMerge
            self.deleteBranchOnMerge = deleteBranchOnMerge
            self.allowMergeCommit = allowMergeCommit
            self.allowUpdateBranch = allowUpdateBranch
            self.useSquashPrTitleAsDefault = useSquashPrTitleAsDefault
            self.squashMergeCommitTitle = squashMergeCommitTitle
            self.squashMergeCommitMessage = squashMergeCommitMessage
            self.mergeCommitTitle = mergeCommitTitle
            self.mergeCommitMessage = mergeCommitMessage
            self.allowForking = allowForking
            self.webCommitSignoffRequired = webCommitSignoffRequired
            self.license = license
            self.organization = organization
            self.parent = parent
            self.source = source
            self.masterBranch = masterBranch
            self.anonymousAccessEnabled = anonymousAccessEnabled
            self.codeOfConduct = codeOfConduct
            self.securityAndAnalysis = securityAndAnalysis
            self.customProperties = customProperties
        }
    }
}

extension GitHub.FullRepository.PullRequestCreationPolicy {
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

extension GitHub.FullRepository.SquashMergeCommitTitle {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "PR_TITLE": .prTitle
            case "COMMIT_OR_PR_TITLE": .commitOrPrTitle
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .prTitle: "PR_TITLE"
        case .commitOrPrTitle: "COMMIT_OR_PR_TITLE"
        case .other(let value): value
        }
    }
}

extension GitHub.FullRepository.SquashMergeCommitMessage {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "PR_BODY": .prBody
            case "COMMIT_MESSAGES": .commitMessages
            case "BLANK": .blank
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .prBody: "PR_BODY"
        case .commitMessages: "COMMIT_MESSAGES"
        case .blank: "BLANK"
        case .other(let value): value
        }
    }
}

extension GitHub.FullRepository.MergeCommitTitle {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "PR_TITLE": .prTitle
            case "MERGE_MESSAGE": .mergeMessage
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .prTitle: "PR_TITLE"
        case .mergeMessage: "MERGE_MESSAGE"
        case .other(let value): value
        }
    }
}

extension GitHub.FullRepository.MergeCommitMessage {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "PR_BODY": .prBody
            case "PR_TITLE": .prTitle
            case "BLANK": .blank
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .prBody: "PR_BODY"
        case .prTitle: "PR_TITLE"
        case .blank: "BLANK"
        case .other(let value): value
        }
    }
}

extension GitHub.FullRepository {
    public enum PullRequestCreationPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case collaboratorsOnly
        case other(Swift.String)
    }
}

extension GitHub.FullRepository {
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

extension GitHub.FullRepository {
    public enum SquashMergeCommitTitle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prTitle
        case commitOrPrTitle
        case other(Swift.String)
    }
}

extension GitHub.FullRepository {
    public enum SquashMergeCommitMessage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prBody
        case commitMessages
        case blank
        case other(Swift.String)
    }
}

extension GitHub.FullRepository {
    public enum MergeCommitTitle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prTitle
        case mergeMessage
        case other(Swift.String)
    }
}

extension GitHub.FullRepository {
    public enum MergeCommitMessage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prBody
        case prTitle
        case blank
        case other(Swift.String)
    }
}
