public import Coder
import Coder_Macros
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
    public struct PullRequest: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: Int64
        public var nodeId: Swift.String
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var diffUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var patchUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var issueUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var commitsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var reviewCommentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var reviewCommentUrl: Swift.String
        public var commentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var statusesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var number: Int64
        public var state: GitHub.PullRequest.State
        public var locked: Bool
        public var title: Swift.String
        public var user: GitHub.SimpleUser
        public var labels: [GitHub.PullRequest.Labels]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var head: GitHub.PullRequest.Head
        public var base: GitHub.PullRequest.Base
        @Named("_links")
        public var links: GitHub.PullRequest.Links
        public var authorAssociation: GitHub.PullRequest.AuthorAssociation
        public var merged: Bool
        public var mergeableState: Swift.String
        public var comments: Int64
        public var reviewComments: Int64
        public var maintainerCanModify: Bool
        public var commits: Int64
        public var additions: Int64
        public var deletions: Int64
        public var changedFiles: Int64
        public var body: Swift.String?
        public var milestone: GitHub.NullableMilestone?
        public var activeLockReason: Swift.String?
        public var closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var mergedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var mergeCommitSha: Swift.String?
        public var assignee: GitHub.NullableSimpleUser?
        public var assignees: [GitHub.SimpleUser]?
        public var requestedReviewers: [GitHub.SimpleUser]?
        public var requestedTeams: [GitHub.TeamSimple]?
        public var autoMerge: GitHub.AutoMerge?
        public var stack: GitHub.PullRequestStack?
        public var draft: Bool?
        public var mergeable: Bool?
        public var rebaseable: Bool?
        public var mergedBy: GitHub.NullableSimpleUser?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: Int64,
            nodeId: Swift.String,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            diffUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            patchUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            issueUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            commitsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            reviewCommentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            reviewCommentUrl: Swift.String,
            commentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            statusesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            number: Int64,
            state: GitHub.PullRequest.State,
            locked: Bool,
            title: Swift.String,
            user: GitHub.SimpleUser,
            labels: [GitHub.PullRequest.Labels],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            head: GitHub.PullRequest.Head,
            base: GitHub.PullRequest.Base,
            links: GitHub.PullRequest.Links,
            authorAssociation: GitHub.PullRequest.AuthorAssociation,
            merged: Bool,
            mergeableState: Swift.String,
            comments: Int64,
            reviewComments: Int64,
            maintainerCanModify: Bool,
            commits: Int64,
            additions: Int64,
            deletions: Int64,
            changedFiles: Int64,
            body: Swift.String? = nil,
            milestone: GitHub.NullableMilestone? = nil,
            activeLockReason: Swift.String? = nil,
            closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mergedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mergeCommitSha: Swift.String? = nil,
            assignee: GitHub.NullableSimpleUser? = nil,
            assignees: [GitHub.SimpleUser]? = nil,
            requestedReviewers: [GitHub.SimpleUser]? = nil,
            requestedTeams: [GitHub.TeamSimple]? = nil,
            autoMerge: GitHub.AutoMerge? = nil,
            stack: GitHub.PullRequestStack? = nil,
            draft: Bool? = nil,
            mergeable: Bool? = nil,
            rebaseable: Bool? = nil,
            mergedBy: GitHub.NullableSimpleUser? = nil
        ) {
            self.url = url
            self.id = id
            self.nodeId = nodeId
            self.htmlUrl = htmlUrl
            self.diffUrl = diffUrl
            self.patchUrl = patchUrl
            self.issueUrl = issueUrl
            self.commitsUrl = commitsUrl
            self.reviewCommentsUrl = reviewCommentsUrl
            self.reviewCommentUrl = reviewCommentUrl
            self.commentsUrl = commentsUrl
            self.statusesUrl = statusesUrl
            self.number = number
            self.state = state
            self.locked = locked
            self.title = title
            self.user = user
            self.labels = labels
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.head = head
            self.base = base
            self.links = links
            self.authorAssociation = authorAssociation
            self.merged = merged
            self.mergeableState = mergeableState
            self.comments = comments
            self.reviewComments = reviewComments
            self.maintainerCanModify = maintainerCanModify
            self.commits = commits
            self.additions = additions
            self.deletions = deletions
            self.changedFiles = changedFiles
            self.body = body
            self.milestone = milestone
            self.activeLockReason = activeLockReason
            self.closedAt = closedAt
            self.mergedAt = mergedAt
            self.mergeCommitSha = mergeCommitSha
            self.assignee = assignee
            self.assignees = assignees
            self.requestedReviewers = requestedReviewers
            self.requestedTeams = requestedTeams
            self.autoMerge = autoMerge
            self.stack = stack
            self.draft = draft
            self.mergeable = mergeable
            self.rebaseable = rebaseable
            self.mergedBy = mergedBy
        }
    }
}

extension GitHub.PullRequest.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "open": .open
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .open: "open"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension GitHub.PullRequest.Labels {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArchivedBy: Hashable, Sendable, JSON.Coded {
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
        public var name: Swift.String?
        public var email: Swift.String?
        public var gravatarId: Swift.String?
        public var starredAt: Swift.String?
        public var userViewType: Swift.String?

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
            name: Swift.String? = nil,
            email: Swift.String? = nil,
            gravatarId: Swift.String? = nil,
            starredAt: Swift.String? = nil,
            userViewType: Swift.String? = nil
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
            self.name = name
            self.email = email
            self.gravatarId = gravatarId
            self.starredAt = starredAt
            self.userViewType = userViewType
        }
    }
}

extension GitHub.PullRequest.AuthorAssociation {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "COLLABORATOR": .collaborator
            case "CONTRIBUTOR": .contributor
            case "FIRST_TIMER": .firstTimer
            case "FIRST_TIME_CONTRIBUTOR": .firstTimeContributor
            case "MANNEQUIN": .mannequin
            case "MEMBER": .member
            case "NONE": .none
            case "OWNER": .owner
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .collaborator: "COLLABORATOR"
        case .contributor: "CONTRIBUTOR"
        case .firstTimer: "FIRST_TIMER"
        case .firstTimeContributor: "FIRST_TIME_CONTRIBUTOR"
        case .mannequin: "MANNEQUIN"
        case .member: "MEMBER"
        case .none: "NONE"
        case .owner: "OWNER"
        case .other(let value): value
        }
    }
}

extension GitHub.PullRequest {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case other(Swift.String)
    }
}

extension GitHub.PullRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Labels: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var url: Swift.String
        public var name: Swift.String
        public var color: Swift.String
        public var `default`: Bool
        public var description: Swift.String?
        public var archivedBy: GitHub.PullRequest.Labels.ArchivedBy?

        public init(
            id: Int64,
            nodeId: Swift.String,
            url: Swift.String,
            name: Swift.String,
            color: Swift.String,
            default: Bool,
            description: Swift.String? = nil,
            archivedBy: GitHub.PullRequest.Labels.ArchivedBy? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.name = name
            self.color = color
            self.`default` = `default`
            self.description = description
            self.archivedBy = archivedBy
        }
    }
}

extension GitHub.PullRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Head: Hashable, Sendable, JSON.Coded {
        public var label: Swift.String
        public var ref: Swift.String
        public var repo: GitHub.Repository
        public var sha: Swift.String
        public var user: GitHub.SimpleUser

        public init(label: Swift.String, ref: Swift.String, repo: GitHub.Repository, sha: Swift.String, user: GitHub.SimpleUser) {
            self.label = label
            self.ref = ref
            self.repo = repo
            self.sha = sha
            self.user = user
        }
    }
}

extension GitHub.PullRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Base: Hashable, Sendable, JSON.Coded {
        public var label: Swift.String
        public var ref: Swift.String
        public var repo: GitHub.Repository
        public var sha: Swift.String
        public var user: GitHub.SimpleUser

        public init(label: Swift.String, ref: Swift.String, repo: GitHub.Repository, sha: Swift.String, user: GitHub.SimpleUser) {
            self.label = label
            self.ref = ref
            self.repo = repo
            self.sha = sha
            self.user = user
        }
    }
}

extension GitHub.PullRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var comments: GitHub.Link
        public var commits: GitHub.Link
        public var statuses: GitHub.Link
        public var html: GitHub.Link
        public var issue: GitHub.Link
        public var reviewComments: GitHub.Link
        public var reviewComment: GitHub.Link
        public var `self`: GitHub.Link

        public init(
            comments: GitHub.Link,
            commits: GitHub.Link,
            statuses: GitHub.Link,
            html: GitHub.Link,
            issue: GitHub.Link,
            reviewComments: GitHub.Link,
            reviewComment: GitHub.Link,
            self _self: GitHub.Link
        ) {
            self.comments = comments
            self.commits = commits
            self.statuses = statuses
            self.html = html
            self.issue = issue
            self.reviewComments = reviewComments
            self.reviewComment = reviewComment
            self.`self` = _self
        }
    }
}

extension GitHub.PullRequest {
    public enum AuthorAssociation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case collaborator
        case contributor
        case firstTimer
        case firstTimeContributor
        case mannequin
        case member
        case none
        case owner
        case other(Swift.String)
    }
}
