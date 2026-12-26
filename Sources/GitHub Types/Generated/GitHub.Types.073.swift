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
    public struct NullableIssue: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var repositoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var labelsUrl: Swift.String
        public var commentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var eventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var number: Int64
        public var state: Swift.String
        public var title: Swift.String
        public var labels: [GitHub.NullableIssue.Labels]
        public var locked: Bool
        public var comments: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: GitHub.NullableIssue.Status?
        public var stateReason: GitHub.NullableIssue.StateReason?
        public var body: Swift.String?
        public var user: GitHub.NullableSimpleUser?
        public var assignee: GitHub.NullableSimpleUser?
        public var assignees: [GitHub.SimpleUser]?
        public var milestone: GitHub.NullableMilestone?
        public var activeLockReason: Swift.String?
        public var pullRequest: GitHub.NullableIssue.PullRequest?
        public var closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var draft: Bool?
        public var closedBy: GitHub.NullableSimpleUser?
        public var bodyHtml: Swift.String?
        public var bodyText: Swift.String?
        public var timelineUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var type: GitHub.IssueType?
        public var repository: GitHub.Repository?
        public var performedViaGithubApp: GitHub.NullableIntegration?
        public var authorAssociation: GitHub.NullableIssue.AuthorAssociation?
        public var reactions: GitHub.ReactionRollup?
        public var subIssuesSummary: GitHub.SubIssuesSummary?
        public var parentIssueUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var pinnedComment: GitHub.NullableIssueComment?
        public var issueDependenciesSummary: GitHub.IssueDependenciesSummary?
        public var issueFieldValues: [GitHub.IssueFieldValue]?

        public init(
            id: Int64,
            nodeId: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            repositoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            labelsUrl: Swift.String,
            commentsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            eventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            number: Int64,
            state: Swift.String,
            title: Swift.String,
            labels: [GitHub.NullableIssue.Labels],
            locked: Bool,
            comments: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: GitHub.NullableIssue.Status? = nil,
            stateReason: GitHub.NullableIssue.StateReason? = nil,
            body: Swift.String? = nil,
            user: GitHub.NullableSimpleUser? = nil,
            assignee: GitHub.NullableSimpleUser? = nil,
            assignees: [GitHub.SimpleUser]? = nil,
            milestone: GitHub.NullableMilestone? = nil,
            activeLockReason: Swift.String? = nil,
            pullRequest: GitHub.NullableIssue.PullRequest? = nil,
            closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            draft: Bool? = nil,
            closedBy: GitHub.NullableSimpleUser? = nil,
            bodyHtml: Swift.String? = nil,
            bodyText: Swift.String? = nil,
            timelineUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            type: GitHub.IssueType? = nil,
            repository: GitHub.Repository? = nil,
            performedViaGithubApp: GitHub.NullableIntegration? = nil,
            authorAssociation: GitHub.NullableIssue.AuthorAssociation? = nil,
            reactions: GitHub.ReactionRollup? = nil,
            subIssuesSummary: GitHub.SubIssuesSummary? = nil,
            parentIssueUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            pinnedComment: GitHub.NullableIssueComment? = nil,
            issueDependenciesSummary: GitHub.IssueDependenciesSummary? = nil,
            issueFieldValues: [GitHub.IssueFieldValue]? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.repositoryUrl = repositoryUrl
            self.labelsUrl = labelsUrl
            self.commentsUrl = commentsUrl
            self.eventsUrl = eventsUrl
            self.htmlUrl = htmlUrl
            self.number = number
            self.state = state
            self.title = title
            self.labels = labels
            self.locked = locked
            self.comments = comments
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.status = status
            self.stateReason = stateReason
            self.body = body
            self.user = user
            self.assignee = assignee
            self.assignees = assignees
            self.milestone = milestone
            self.activeLockReason = activeLockReason
            self.pullRequest = pullRequest
            self.closedAt = closedAt
            self.draft = draft
            self.closedBy = closedBy
            self.bodyHtml = bodyHtml
            self.bodyText = bodyText
            self.timelineUrl = timelineUrl
            self.type = type
            self.repository = repository
            self.performedViaGithubApp = performedViaGithubApp
            self.authorAssociation = authorAssociation
            self.reactions = reactions
            self.subIssuesSummary = subIssuesSummary
            self.parentIssueUrl = parentIssueUrl
            self.pinnedComment = pinnedComment
            self.issueDependenciesSummary = issueDependenciesSummary
            self.issueFieldValues = issueFieldValues
        }
    }
}

extension GitHub.NullableIssue.StateReason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "reopened": .reopened
            case "not_planned": .notPlanned
            case "duplicate": .duplicate
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .completed: "completed"
        case .reopened: "reopened"
        case .notPlanned: "not_planned"
        case .duplicate: "duplicate"
        case .other(let value): value
        }
    }
}

extension GitHub.NullableIssue.Labels.Object {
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

extension GitHub.NullableIssue.Labels {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                if json.isObject { return .object(try GitHub.NullableIssue.Labels.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .object(let value): try GitHub.NullableIssue.Labels.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.NullableIssue.Labels {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var nodeId: Swift.String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var name: Swift.String?
        public var description: Swift.String?
        public var color: Swift.String?
        public var `default`: Bool?
        public var archivedBy: GitHub.NullableIssue.Labels.Object.ArchivedBy?

        public init(
            id: Int64? = nil,
            nodeId: Swift.String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            name: Swift.String? = nil,
            description: Swift.String? = nil,
            color: Swift.String? = nil,
            default: Bool? = nil,
            archivedBy: GitHub.NullableIssue.Labels.Object.ArchivedBy? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.name = name
            self.description = description
            self.color = color
            self.`default` = `default`
            self.archivedBy = archivedBy
        }
    }
}

extension GitHub.NullableIssue.AuthorAssociation {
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

extension GitHub.NullableIssue {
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

extension GitHub.NullableIssue {
    public enum StateReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case reopened
        case notPlanned
        case duplicate
        case other(Swift.String)
    }
}

extension GitHub.NullableIssue {
    public enum Labels: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case object(GitHub.NullableIssue.Labels.Object)
        case other(JSON)
    }
}

extension GitHub.NullableIssue {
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

extension GitHub.NullableIssue {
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
