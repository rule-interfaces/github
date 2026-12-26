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
    public struct ProjectsV2ItemSimple: Hashable, Sendable, JSON.Coded {
        public var id: Double
        public var contentType: GitHub.ProjectsV2ItemSimple.ContentType
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var nodeId: Swift.String?
        public var content: GitHub.ProjectsV2ItemSimple.Content?
        public var creator: GitHub.SimpleUser?
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var projectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var itemUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            id: Double,
            contentType: GitHub.ProjectsV2ItemSimple.ContentType,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            nodeId: Swift.String? = nil,
            content: GitHub.ProjectsV2ItemSimple.Content? = nil,
            creator: GitHub.SimpleUser? = nil,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            projectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            itemUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.id = id
            self.contentType = contentType
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.nodeId = nodeId
            self.content = content
            self.creator = creator
            self.archivedAt = archivedAt
            self.projectUrl = projectUrl
            self.itemUrl = itemUrl
        }
    }
}

extension GitHub.ProjectsV2ItemSimple.Content {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject
                    && GitHub.has(
                        json,
                        [
                            "_links",
                            "labels",
                            "base",
                            "comments_url",
                            "commits_url",
                            "created_at",
                            "diff_url",
                            "head",
                            "html_url",
                            "id",
                            "node_id",
                            "issue_url",
                            "number",
                            "patch_url",
                            "review_comment_url",
                            "review_comments_url",
                            "statuses_url",
                            "state",
                            "locked",
                            "title",
                            "updated_at",
                            "url",
                            "author_association",
                        ]
                    )
                {
                    return .pullRequestSimple(try GitHub.PullRequestSimple.coder.parse(json: json))
                }
                if json.isObject
                    && GitHub.has(
                        json,
                        [
                            "comments",
                            "comments_url",
                            "events_url",
                            "html_url",
                            "id",
                            "node_id",
                            "labels",
                            "labels_url",
                            "number",
                            "repository_url",
                            "state",
                            "locked",
                            "title",
                            "url",
                            "created_at",
                            "updated_at",
                        ]
                    )
                {
                    return .issue(try GitHub.Issue.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["id", "node_id", "title", "created_at", "updated_at"]) { return .projectsV2DraftIssue(try GitHub.ProjectsV2DraftIssue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .issue(let value): try GitHub.Issue.coder.json(value)
                case .pullRequestSimple(let value): try GitHub.PullRequestSimple.coder.json(value)
                case .projectsV2DraftIssue(let value): try GitHub.ProjectsV2DraftIssue.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.ProjectsV2ItemSimple.ContentType {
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

extension GitHub.ProjectsV2ItemSimple {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case issue(GitHub.Issue)
        indirect case pullRequestSimple(GitHub.PullRequestSimple)
        indirect case projectsV2DraftIssue(GitHub.ProjectsV2DraftIssue)
        case other(JSON)
    }
}

extension GitHub.ProjectsV2ItemSimple {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issue
        case pullRequest
        case draftIssue
        case other(Swift.String)
    }
}
