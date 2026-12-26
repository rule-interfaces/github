public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHubContracts10.User.Installations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repositories: Repositories.Interface, Sendable {
        public protocol Interface {
            func list(
                installationId: Int64,
                _ query: GitHubContracts10.User.Installations.Repositories.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Installations.Repositories.Reply.ListHeaders, GitHubContracts10.User.Installations.Repositories.Reply.List>
            func replace(installationId: Int64, repositoryId: Int64) async throws(GitHub.Failure)
            func delete(installationId: Int64, repositoryId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts10.User.Installations.Repositories: HTTP.Interface {}

extension GitHubContracts10.User.Installations.Repositories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/installations"
        \.installationId
        "repositories"
        HTTP.Query.form(GitHubContracts10.User.Installations.Repositories.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.User.Installations.Repositories.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts10.User.Installations.Repositories.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(GitHubContracts10.User.Installations.Repositories.Reply.ListHeaders.self),
                HTTP.Reply.JSON(GitHubContracts10.User.Installations.Repositories.Reply.List.coder)
            ),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts10.User.Installations.Repositories.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "user/installations"
        \.installationId
        "repositories"
        \.repositoryId
    }
}

extension GitHubContracts10.User.Installations.Repositories.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user/installations"
        \.installationId
        "repositories"
        \.repositoryId
    }
}

extension GitHubContracts10.User.Installations.Repositories {
    public enum Request {}
}

extension GitHubContracts10.User.Installations.Repositories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?

        public init(perPage: Int64? = nil, page: Int64? = nil) {
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts10.User.Installations.Repositories {
    public enum Reply {}
}

extension GitHubContracts10.User.Installations.Repositories.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.Installations.Repositories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var repositories: [GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories]
        public var repositorySelection: Swift.String?

        public init(totalCount: Int64, repositories: [GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories], repositorySelection: Swift.String? = nil) {
            self.totalCount = totalCount
            self.repositories = repositories
            self.repositorySelection = repositorySelection
        }
    }
}

extension GitHubContracts10.User.Installations.Repositories.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.User.Installations.Repositories.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.PullRequestCreationPolicy {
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

extension GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.SquashMergeCommitTitle {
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

extension GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.SquashMergeCommitMessage {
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

extension GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.MergeCommitTitle {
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

extension GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.MergeCommitMessage {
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

extension GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var admin: Bool
        public var pull: Bool
        public var push: Bool
        public var triage: Bool?
        public var maintain: Bool?

        public init(admin: Bool, pull: Bool, push: Bool, triage: Bool? = nil, maintain: Bool? = nil) {
            self.admin = admin
            self.pull = pull
            self.push = push
            self.triage = triage
            self.maintain = maintain
        }
    }
}

extension GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories {
    public enum PullRequestCreationPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case collaboratorsOnly
        case other(Swift.String)
    }
}

extension GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories {
    public enum SquashMergeCommitTitle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prTitle
        case commitOrPrTitle
        case other(Swift.String)
    }
}

extension GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories {
    public enum SquashMergeCommitMessage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prBody
        case commitMessages
        case blank
        case other(Swift.String)
    }
}

extension GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories {
    public enum MergeCommitTitle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prTitle
        case mergeMessage
        case other(Swift.String)
    }
}

extension GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories {
    public enum MergeCommitMessage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prBody
        case prTitle
        case blank
        case other(Swift.String)
    }
}

extension GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeSearchIndexStatus: Hashable, Sendable, JSON.Coded {
        public var lexicalSearchOk: Bool?
        public var lexicalCommitSha: Swift.String?

        public init(lexicalSearchOk: Bool? = nil, lexicalCommitSha: Swift.String? = nil) {
            self.lexicalSearchOk = lexicalSearchOk
            self.lexicalCommitSha = lexicalCommitSha
        }
    }
}

extension GitHubContracts10.User.Installations.Repositories.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repositories: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var name: Swift.String
        public var fullName: Swift.String
        public var forks: Int64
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
        public var hasDownloads: Bool
        public var archived: Bool
        public var disabled: Bool
        public var openIssues: Int64
        public var watchers: Int64
        public var license: GitHub.NullableLicenseSimple?
        public var permissions: GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.Permissions?
        public var description: Swift.String?
        public var mirrorUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var homepage: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var language: Swift.String?
        public var isTemplate: Bool?
        public var topics: [Swift.String]?
        public var hasDiscussions: Bool?
        public var hasPullRequests: Bool?
        public var pullRequestCreationPolicy: GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.PullRequestCreationPolicy?
        public var visibility: Swift.String?
        public var pushedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowRebaseMerge: Bool?
        public var tempCloneToken: Swift.String?
        public var allowSquashMerge: Bool?
        public var allowAutoMerge: Bool?
        public var deleteBranchOnMerge: Bool?
        public var allowUpdateBranch: Bool?
        public var useSquashPrTitleAsDefault: Bool?
        public var squashMergeCommitTitle: GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.SquashMergeCommitTitle?
        public var squashMergeCommitMessage: GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.SquashMergeCommitMessage?
        public var mergeCommitTitle: GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.MergeCommitTitle?
        public var mergeCommitMessage: GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.MergeCommitMessage?
        public var allowMergeCommit: Bool?
        public var allowForking: Bool?
        public var webCommitSignoffRequired: Bool?
        public var masterBranch: Swift.String?
        public var starredAt: Swift.String?
        public var anonymousAccessEnabled: Bool?
        public var codeSearchIndexStatus: GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.CodeSearchIndexStatus?
        public var customProperties: JSON?

        public init(
            id: Int64,
            nodeId: Swift.String,
            name: Swift.String,
            fullName: Swift.String,
            forks: Int64,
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
            hasDownloads: Bool,
            archived: Bool,
            disabled: Bool,
            openIssues: Int64,
            watchers: Int64,
            license: GitHub.NullableLicenseSimple? = nil,
            permissions: GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.Permissions? = nil,
            description: Swift.String? = nil,
            mirrorUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            homepage: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            language: Swift.String? = nil,
            isTemplate: Bool? = nil,
            topics: [Swift.String]? = nil,
            hasDiscussions: Bool? = nil,
            hasPullRequests: Bool? = nil,
            pullRequestCreationPolicy: GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.PullRequestCreationPolicy? = nil,
            visibility: Swift.String? = nil,
            pushedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowRebaseMerge: Bool? = nil,
            tempCloneToken: Swift.String? = nil,
            allowSquashMerge: Bool? = nil,
            allowAutoMerge: Bool? = nil,
            deleteBranchOnMerge: Bool? = nil,
            allowUpdateBranch: Bool? = nil,
            useSquashPrTitleAsDefault: Bool? = nil,
            squashMergeCommitTitle: GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.SquashMergeCommitTitle? = nil,
            squashMergeCommitMessage: GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.SquashMergeCommitMessage? = nil,
            mergeCommitTitle: GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.MergeCommitTitle? = nil,
            mergeCommitMessage: GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.MergeCommitMessage? = nil,
            allowMergeCommit: Bool? = nil,
            allowForking: Bool? = nil,
            webCommitSignoffRequired: Bool? = nil,
            masterBranch: Swift.String? = nil,
            starredAt: Swift.String? = nil,
            anonymousAccessEnabled: Bool? = nil,
            codeSearchIndexStatus: GitHubContracts10.User.Installations.Repositories.Reply.List.Repositories.CodeSearchIndexStatus? = nil,
            customProperties: JSON? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.fullName = fullName
            self.forks = forks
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
            self.hasDownloads = hasDownloads
            self.archived = archived
            self.disabled = disabled
            self.openIssues = openIssues
            self.watchers = watchers
            self.license = license
            self.permissions = permissions
            self.description = description
            self.mirrorUrl = mirrorUrl
            self.homepage = homepage
            self.language = language
            self.isTemplate = isTemplate
            self.topics = topics
            self.hasDiscussions = hasDiscussions
            self.hasPullRequests = hasPullRequests
            self.pullRequestCreationPolicy = pullRequestCreationPolicy
            self.visibility = visibility
            self.pushedAt = pushedAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.allowRebaseMerge = allowRebaseMerge
            self.tempCloneToken = tempCloneToken
            self.allowSquashMerge = allowSquashMerge
            self.allowAutoMerge = allowAutoMerge
            self.deleteBranchOnMerge = deleteBranchOnMerge
            self.allowUpdateBranch = allowUpdateBranch
            self.useSquashPrTitleAsDefault = useSquashPrTitleAsDefault
            self.squashMergeCommitTitle = squashMergeCommitTitle
            self.squashMergeCommitMessage = squashMergeCommitMessage
            self.mergeCommitTitle = mergeCommitTitle
            self.mergeCommitMessage = mergeCommitMessage
            self.allowMergeCommit = allowMergeCommit
            self.allowForking = allowForking
            self.webCommitSignoffRequired = webCommitSignoffRequired
            self.masterBranch = masterBranch
            self.starredAt = starredAt
            self.anonymousAccessEnabled = anonymousAccessEnabled
            self.codeSearchIndexStatus = codeSearchIndexStatus
            self.customProperties = customProperties
        }
    }
}
