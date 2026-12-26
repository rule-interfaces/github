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
    public struct IssueSearchResultItem: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var repositoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var labelsUrl: Swift.String
        public var commentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var eventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: Int64
        public var nodeId: Swift.String
        public var number: Int64
        public var title: Swift.String
        public var locked: Bool
        public var labels: [GitHub.IssueSearchResultItem.Labels]
        public var state: Swift.String
        public var comments: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var score: Double
        public var authorAssociation: GitHub.IssueSearchResultItem.AuthorAssociation
        public var status: GitHub.IssueSearchResultItem.Status?
        public var activeLockReason: Swift.String?
        public var assignees: [GitHub.SimpleUser]?
        public var user: GitHub.NullableSimpleUser?
        public var subIssuesSummary: GitHub.SubIssuesSummary?
        public var parentIssueUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var issueDependenciesSummary: GitHub.IssueDependenciesSummary?
        public var issueFieldValues: [GitHub.IssueFieldValue]?
        public var stateReason: Swift.String?
        public var assignee: GitHub.NullableSimpleUser?
        public var milestone: GitHub.NullableMilestone?
        public var closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var textMatches: [GitHub.IssueSearchResultItem.TextMatches]?
        public var pullRequest: GitHub.IssueSearchResultItem.PullRequest?
        public var body: Swift.String?
        public var draft: Bool?
        public var repository: GitHub.Repository?
        public var bodyHtml: Swift.String?
        public var bodyText: Swift.String?
        public var timelineUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var type: GitHub.IssueType?
        public var performedViaGithubApp: GitHub.NullableIntegration?
        public var pinnedComment: GitHub.NullableIssueComment?
        public var reactions: GitHub.ReactionRollup?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            repositoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            labelsUrl: Swift.String,
            commentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            eventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: Int64,
            nodeId: Swift.String,
            number: Int64,
            title: Swift.String,
            locked: Bool,
            labels: [GitHub.IssueSearchResultItem.Labels],
            state: Swift.String,
            comments: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            score: Double,
            authorAssociation: GitHub.IssueSearchResultItem.AuthorAssociation,
            status: GitHub.IssueSearchResultItem.Status? = nil,
            activeLockReason: Swift.String? = nil,
            assignees: [GitHub.SimpleUser]? = nil,
            user: GitHub.NullableSimpleUser? = nil,
            subIssuesSummary: GitHub.SubIssuesSummary? = nil,
            parentIssueUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            issueDependenciesSummary: GitHub.IssueDependenciesSummary? = nil,
            issueFieldValues: [GitHub.IssueFieldValue]? = nil,
            stateReason: Swift.String? = nil,
            assignee: GitHub.NullableSimpleUser? = nil,
            milestone: GitHub.NullableMilestone? = nil,
            closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            textMatches: [GitHub.IssueSearchResultItem.TextMatches]? = nil,
            pullRequest: GitHub.IssueSearchResultItem.PullRequest? = nil,
            body: Swift.String? = nil,
            draft: Bool? = nil,
            repository: GitHub.Repository? = nil,
            bodyHtml: Swift.String? = nil,
            bodyText: Swift.String? = nil,
            timelineUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            type: GitHub.IssueType? = nil,
            performedViaGithubApp: GitHub.NullableIntegration? = nil,
            pinnedComment: GitHub.NullableIssueComment? = nil,
            reactions: GitHub.ReactionRollup? = nil
        ) {
            self.url = url
            self.repositoryUrl = repositoryUrl
            self.labelsUrl = labelsUrl
            self.commentsUrl = commentsUrl
            self.eventsUrl = eventsUrl
            self.htmlUrl = htmlUrl
            self.id = id
            self.nodeId = nodeId
            self.number = number
            self.title = title
            self.locked = locked
            self.labels = labels
            self.state = state
            self.comments = comments
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.score = score
            self.authorAssociation = authorAssociation
            self.status = status
            self.activeLockReason = activeLockReason
            self.assignees = assignees
            self.user = user
            self.subIssuesSummary = subIssuesSummary
            self.parentIssueUrl = parentIssueUrl
            self.issueDependenciesSummary = issueDependenciesSummary
            self.issueFieldValues = issueFieldValues
            self.stateReason = stateReason
            self.assignee = assignee
            self.milestone = milestone
            self.closedAt = closedAt
            self.textMatches = textMatches
            self.pullRequest = pullRequest
            self.body = body
            self.draft = draft
            self.repository = repository
            self.bodyHtml = bodyHtml
            self.bodyText = bodyText
            self.timelineUrl = timelineUrl
            self.type = type
            self.performedViaGithubApp = performedViaGithubApp
            self.pinnedComment = pinnedComment
            self.reactions = reactions
        }
    }
}

extension GitHub.IssueSearchResultItem.Labels {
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

extension GitHub.IssueSearchResultItem.TextMatches {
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

extension GitHub.IssueSearchResultItem.AuthorAssociation {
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

extension GitHub.IssueSearchResultItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var category: Swift.String

        public init(id: Int64, name: Swift.String, category: Swift.String) {
            self.id = id
            self.name = name
            self.category = category
        }
    }
}

extension GitHub.IssueSearchResultItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Labels: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var nodeId: Swift.String?
        public var url: Swift.String?
        public var name: Swift.String?
        public var color: Swift.String?
        public var `default`: Bool?
        public var description: Swift.String?
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var archivedBy: GitHub.IssueSearchResultItem.Labels.ArchivedBy?

        public init(
            id: Int64? = nil,
            nodeId: Swift.String? = nil,
            url: Swift.String? = nil,
            name: Swift.String? = nil,
            color: Swift.String? = nil,
            default: Bool? = nil,
            description: Swift.String? = nil,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            archivedBy: GitHub.IssueSearchResultItem.Labels.ArchivedBy? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.name = name
            self.color = color
            self.`default` = `default`
            self.description = description
            self.archivedAt = archivedAt
            self.archivedBy = archivedBy
        }
    }
}

extension GitHub.IssueSearchResultItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextMatches: Hashable, Sendable, JSON.Coded {
        public var objectUrl: Swift.String?
        public var objectType: Swift.String?
        public var property: Swift.String?
        public var fragment: Swift.String?
        public var matches: [GitHub.IssueSearchResultItem.TextMatches.Matches]?

        public init(
            objectUrl: Swift.String? = nil,
            objectType: Swift.String? = nil,
            property: Swift.String? = nil,
            fragment: Swift.String? = nil,
            matches: [GitHub.IssueSearchResultItem.TextMatches.Matches]? = nil
        ) {
            self.objectUrl = objectUrl
            self.objectType = objectType
            self.property = property
            self.fragment = fragment
            self.matches = matches
        }
    }
}

extension GitHub.IssueSearchResultItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequest: Hashable, Sendable, JSON.Coded {
        public var mergedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var diffUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var patchUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            mergedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            diffUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            patchUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.mergedAt = mergedAt
            self.diffUrl = diffUrl
            self.htmlUrl = htmlUrl
            self.patchUrl = patchUrl
            self.url = url
        }
    }
}

extension GitHub.IssueSearchResultItem {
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
