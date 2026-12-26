public import Coder
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import GitHub
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectsV2ItemWithContent: Hashable, Sendable, JSON.Coded {
        public var id: Double
        public var contentType: GitHub.ProjectsV2ItemWithContent.ContentType
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var nodeId: Swift.String?
        public var projectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var content: JSON?
        public var creator: GitHub.SimpleUser?
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var itemUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var fields: [JSON]?

        public init(
            id: Double,
            contentType: GitHub.ProjectsV2ItemWithContent.ContentType,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            nodeId: Swift.String? = nil,
            projectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            content: JSON? = nil,
            creator: GitHub.SimpleUser? = nil,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            itemUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            fields: [JSON]? = nil
        ) {
            self.id = id
            self.contentType = contentType
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.nodeId = nodeId
            self.projectUrl = projectUrl
            self.content = content
            self.creator = creator
            self.archivedAt = archivedAt
            self.itemUrl = itemUrl
            self.fields = fields
        }
    }
}

extension GitHub.ProjectsV2ItemWithContent.ContentType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "Issue": .issue
            case "PullRequest": .pullRequest
            case "DraftIssue": .draftIssue
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .issue: "Issue"
        case .pullRequest: "PullRequest"
        case .draftIssue: "DraftIssue"
        case .other(let value): value
        }
    }
}

extension GitHub.ProjectsV2ItemWithContent {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issue
        case pullRequest
        case draftIssue
        case other(Swift.String)
    }
}
