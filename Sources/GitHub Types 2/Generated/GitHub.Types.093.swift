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
    public struct ReviewComment: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: Int64
        public var nodeId: Swift.String
        public var diffHunk: Swift.String
        public var path: Swift.String
        public var originalPosition: Int64
        public var commitId: Swift.String
        public var originalCommitId: Swift.String
        public var body: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var pullRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var authorAssociation: GitHub.ReviewComment.AuthorAssociation
        @Named("_links")
        public var links: GitHub.ReviewComment.Links
        public var isCopilotCodeReview: Bool?
        public var copilotCodeReviewSeverity: GitHub.ReviewComment.CopilotCodeReviewSeverity?
        public var copilotCodeReviewSources: [GitHub.ReviewComment.CopilotCodeReviewSources]?
        public var pullRequestReviewId: Int64?
        public var position: Int64?
        public var inReplyToId: Int64?
        public var user: GitHub.NullableSimpleUser?
        public var bodyText: Swift.String?
        public var bodyHtml: Swift.String?
        public var reactions: GitHub.ReactionRollup?
        public var side: GitHub.ReviewComment.Side?
        public var startSide: GitHub.ReviewComment.StartSide?
        public var line: Int64?
        public var originalLine: Int64?
        public var startLine: Int64?
        public var originalStartLine: Int64?
        public var subjectType: GitHub.ReviewComment.SubjectType?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: Int64,
            nodeId: Swift.String,
            diffHunk: Swift.String,
            path: Swift.String,
            originalPosition: Int64,
            commitId: Swift.String,
            originalCommitId: Swift.String,
            body: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            pullRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            authorAssociation: GitHub.ReviewComment.AuthorAssociation,
            links: GitHub.ReviewComment.Links,
            isCopilotCodeReview: Bool? = nil,
            copilotCodeReviewSeverity: GitHub.ReviewComment.CopilotCodeReviewSeverity? = nil,
            copilotCodeReviewSources: [GitHub.ReviewComment.CopilotCodeReviewSources]? = nil,
            pullRequestReviewId: Int64? = nil,
            position: Int64? = nil,
            inReplyToId: Int64? = nil,
            user: GitHub.NullableSimpleUser? = nil,
            bodyText: Swift.String? = nil,
            bodyHtml: Swift.String? = nil,
            reactions: GitHub.ReactionRollup? = nil,
            side: GitHub.ReviewComment.Side? = nil,
            startSide: GitHub.ReviewComment.StartSide? = nil,
            line: Int64? = nil,
            originalLine: Int64? = nil,
            startLine: Int64? = nil,
            originalStartLine: Int64? = nil,
            subjectType: GitHub.ReviewComment.SubjectType? = nil
        ) {
            self.url = url
            self.id = id
            self.nodeId = nodeId
            self.diffHunk = diffHunk
            self.path = path
            self.originalPosition = originalPosition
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
            self.inReplyToId = inReplyToId
            self.user = user
            self.bodyText = bodyText
            self.bodyHtml = bodyHtml
            self.reactions = reactions
            self.side = side
            self.startSide = startSide
            self.line = line
            self.originalLine = originalLine
            self.startLine = startLine
            self.originalStartLine = originalStartLine
            self.subjectType = subjectType
        }
    }
}

extension GitHub.ReviewComment.CopilotCodeReviewSeverity {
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

extension GitHub.ReviewComment.CopilotCodeReviewSources.Kind {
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

extension GitHub.ReviewComment.CopilotCodeReviewSources.Scope {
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

extension GitHub.ReviewComment.CopilotCodeReviewSources {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skill
        case mcp
        case customInstructions
        case customAgent
        case other(Swift.String)
    }
}

extension GitHub.ReviewComment.CopilotCodeReviewSources {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case organization
        case enterprise
        case plugin
        case other(Swift.String)
    }
}

extension GitHub.ReviewComment.AuthorAssociation {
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

extension GitHub.ReviewComment.Side {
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

extension GitHub.ReviewComment.StartSide {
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

extension GitHub.ReviewComment.SubjectType {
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

extension GitHub.ReviewComment {
    public enum CopilotCodeReviewSeverity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(Swift.String)
    }
}

extension GitHub.ReviewComment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopilotCodeReviewSources: Hashable, Sendable, JSON.Coded {
        public var kind: GitHub.ReviewComment.CopilotCodeReviewSources.Kind
        public var name: Swift.String
        public var path: Swift.String?
        public var contributorId: Swift.String?
        public var scope: GitHub.ReviewComment.CopilotCodeReviewSources.Scope?
        public var pluginName: Swift.String?

        public init(
            kind: GitHub.ReviewComment.CopilotCodeReviewSources.Kind,
            name: Swift.String,
            path: Swift.String? = nil,
            contributorId: Swift.String? = nil,
            scope: GitHub.ReviewComment.CopilotCodeReviewSources.Scope? = nil,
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

extension GitHub.ReviewComment {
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

extension GitHub.ReviewComment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: GitHub.Link
        public var html: GitHub.Link
        public var pullRequest: GitHub.Link

        public init(self _self: GitHub.Link, html: GitHub.Link, pullRequest: GitHub.Link) {
            self.`self` = _self
            self.html = html
            self.pullRequest = pullRequest
        }
    }
}

extension GitHub.ReviewComment {
    public enum Side: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case other(Swift.String)
    }
}

extension GitHub.ReviewComment {
    public enum StartSide: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case other(Swift.String)
    }
}

extension GitHub.ReviewComment {
    public enum SubjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case line
        case file
        case other(Swift.String)
    }
}
