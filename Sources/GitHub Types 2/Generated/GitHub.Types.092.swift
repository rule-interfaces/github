public import Coder
import Coder_Macros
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
    public struct PullRequestReviewComment: Hashable, Sendable, JSON.Coded {
        public var url: Swift.String
        public var id: Int64
        public var nodeId: Swift.String
        public var diffHunk: Swift.String
        public var path: Swift.String
        public var commitId: Swift.String
        public var originalCommitId: Swift.String
        public var body: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var pullRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var authorAssociation: GitHub.PullRequestReviewComment.AuthorAssociation
        @Named("_links")
        public var links: GitHub.PullRequestReviewComment.Links
        public var isCopilotCodeReview: Bool?
        public var copilotCodeReviewSeverity: GitHub.PullRequestReviewComment.CopilotCodeReviewSeverity?
        public var copilotCodeReviewSources: [GitHub.PullRequestReviewComment.CopilotCodeReviewSources]?
        public var pullRequestReviewId: Int64?
        public var position: Int64?
        public var originalPosition: Int64?
        public var inReplyToId: Int64?
        public var user: GitHub.NullableSimpleUser?
        public var startLine: Int64?
        public var originalStartLine: Int64?
        public var startSide: GitHub.PullRequestReviewComment.StartSide?
        public var line: Int64?
        public var originalLine: Int64?
        public var side: GitHub.PullRequestReviewComment.Side?
        public var subjectType: GitHub.PullRequestReviewComment.SubjectType?
        public var reactions: GitHub.ReactionRollup?
        public var bodyHtml: Swift.String?
        public var bodyText: Swift.String?

        public init(
            url: Swift.String,
            id: Int64,
            nodeId: Swift.String,
            diffHunk: Swift.String,
            path: Swift.String,
            commitId: Swift.String,
            originalCommitId: Swift.String,
            body: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            pullRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            authorAssociation: GitHub.PullRequestReviewComment.AuthorAssociation,
            links: GitHub.PullRequestReviewComment.Links,
            isCopilotCodeReview: Bool? = nil,
            copilotCodeReviewSeverity: GitHub.PullRequestReviewComment.CopilotCodeReviewSeverity? = nil,
            copilotCodeReviewSources: [GitHub.PullRequestReviewComment.CopilotCodeReviewSources]? = nil,
            pullRequestReviewId: Int64? = nil,
            position: Int64? = nil,
            originalPosition: Int64? = nil,
            inReplyToId: Int64? = nil,
            user: GitHub.NullableSimpleUser? = nil,
            startLine: Int64? = nil,
            originalStartLine: Int64? = nil,
            startSide: GitHub.PullRequestReviewComment.StartSide? = nil,
            line: Int64? = nil,
            originalLine: Int64? = nil,
            side: GitHub.PullRequestReviewComment.Side? = nil,
            subjectType: GitHub.PullRequestReviewComment.SubjectType? = nil,
            reactions: GitHub.ReactionRollup? = nil,
            bodyHtml: Swift.String? = nil,
            bodyText: Swift.String? = nil
        ) {
            self.url = url
            self.id = id
            self.nodeId = nodeId
            self.diffHunk = diffHunk
            self.path = path
            self.commitId = commitId
            self.originalCommitId = originalCommitId
            self.body = body
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.htmlUrl = htmlUrl
            self.pullRequestUrl = pullRequestUrl
            self.authorAssociation = authorAssociation
            self.links = links
            self.isCopilotCodeReview = isCopilotCodeReview
            self.copilotCodeReviewSeverity = copilotCodeReviewSeverity
            self.copilotCodeReviewSources = copilotCodeReviewSources
            self.pullRequestReviewId = pullRequestReviewId
            self.position = position
            self.originalPosition = originalPosition
            self.inReplyToId = inReplyToId
            self.user = user
            self.startLine = startLine
            self.originalStartLine = originalStartLine
            self.startSide = startSide
            self.line = line
            self.originalLine = originalLine
            self.side = side
            self.subjectType = subjectType
            self.reactions = reactions
            self.bodyHtml = bodyHtml
            self.bodyText = bodyText
        }
    }
}

extension GitHub.PullRequestReviewComment.CopilotCodeReviewSeverity {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension GitHub.PullRequestReviewComment.CopilotCodeReviewSources.Kind {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "SKILL": .skill
            case "MCP": .mcp
            case "CUSTOM_INSTRUCTIONS": .customInstructions
            case "CUSTOM_AGENT": .customAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .skill: "SKILL"
        case .mcp: "MCP"
        case .customInstructions: "CUSTOM_INSTRUCTIONS"
        case .customAgent: "CUSTOM_AGENT"
        case .other(let value): value
        }
    }
}

extension GitHub.PullRequestReviewComment.CopilotCodeReviewSources.Scope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "REPOSITORY": .repository
            case "ORGANIZATION": .organization
            case "ENTERPRISE": .enterprise
            case "PLUGIN": .plugin
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "REPOSITORY"
        case .organization: "ORGANIZATION"
        case .enterprise: "ENTERPRISE"
        case .plugin: "PLUGIN"
        case .other(let value): value
        }
    }
}

extension GitHub.PullRequestReviewComment.CopilotCodeReviewSources {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skill
        case mcp
        case customInstructions
        case customAgent
        case other(Swift.String)
    }
}

extension GitHub.PullRequestReviewComment.CopilotCodeReviewSources {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case enterprise
        case plugin
        case other(Swift.String)
    }
}

extension GitHub.PullRequestReviewComment.AuthorAssociation {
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

extension GitHub.PullRequestReviewComment.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfValue: Hashable, Sendable, JSON.Coded {
        public var href: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(href: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.href = href
        }
    }
}

extension GitHub.PullRequestReviewComment.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Html: Hashable, Sendable, JSON.Coded {
        public var href: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(href: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.href = href
        }
    }
}

extension GitHub.PullRequestReviewComment.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequest: Hashable, Sendable, JSON.Coded {
        public var href: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(href: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.href = href
        }
    }
}

extension GitHub.PullRequestReviewComment.StartSide {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "LEFT": .left
            case "RIGHT": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .left: "LEFT"
        case .right: "RIGHT"
        case .other(let value): value
        }
    }
}

extension GitHub.PullRequestReviewComment.Side {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "LEFT": .left
            case "RIGHT": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .left: "LEFT"
        case .right: "RIGHT"
        case .other(let value): value
        }
    }
}

extension GitHub.PullRequestReviewComment.SubjectType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "line": .line
            case "file": .file
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .line: "line"
        case .file: "file"
        case .other(let value): value
        }
    }
}

extension GitHub.PullRequestReviewComment {
    public enum CopilotCodeReviewSeverity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(Swift.String)
    }
}

extension GitHub.PullRequestReviewComment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopilotCodeReviewSources: Hashable, Sendable, JSON.Coded {
        public var kind: GitHub.PullRequestReviewComment.CopilotCodeReviewSources.Kind
        public var name: Swift.String
        public var path: Swift.String?
        public var contributorId: Swift.String?
        public var scope: GitHub.PullRequestReviewComment.CopilotCodeReviewSources.Scope?
        public var pluginName: Swift.String?

        public init(
            kind: GitHub.PullRequestReviewComment.CopilotCodeReviewSources.Kind,
            name: Swift.String,
            path: Swift.String? = nil,
            contributorId: Swift.String? = nil,
            scope: GitHub.PullRequestReviewComment.CopilotCodeReviewSources.Scope? = nil,
            pluginName: Swift.String? = nil
        ) {
            self.kind = kind
            self.name = name
            self.path = path
            self.contributorId = contributorId
            self.scope = scope
            self.pluginName = pluginName
        }
    }
}

extension GitHub.PullRequestReviewComment {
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

extension GitHub.PullRequestReviewComment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: GitHub.PullRequestReviewComment.Links.SelfValue
        public var html: GitHub.PullRequestReviewComment.Links.Html
        public var pullRequest: GitHub.PullRequestReviewComment.Links.PullRequest

        public init(self _self: GitHub.PullRequestReviewComment.Links.SelfValue, html: GitHub.PullRequestReviewComment.Links.Html, pullRequest: GitHub.PullRequestReviewComment.Links.PullRequest) {
            self.`self` = _self
            self.html = html
            self.pullRequest = pullRequest
        }
    }
}

extension GitHub.PullRequestReviewComment {
    public enum StartSide: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case other(Swift.String)
    }
}

extension GitHub.PullRequestReviewComment {
    public enum Side: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case other(Swift.String)
    }
}

extension GitHub.PullRequestReviewComment {
    public enum SubjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case line
        case file
        case other(Swift.String)
    }
}
