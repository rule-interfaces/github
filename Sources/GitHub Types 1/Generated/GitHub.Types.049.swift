public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopilotSpaceResource: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var resourceType: GitHub.CopilotSpaceResource.ResourceType
        public var metadata: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var copilotChatAttachmentId: Int64?

        public init(
            id: Int64,
            resourceType: GitHub.CopilotSpaceResource.ResourceType,
            metadata: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            copilotChatAttachmentId: Int64? = nil
        ) {
            self.id = id
            self.resourceType = resourceType
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.copilotChatAttachmentId = copilotChatAttachmentId
        }
    }
}

extension GitHub.CopilotSpaceResource.ResourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "repository": .repository
            case "github_file": .githubFile
            case "free_text": .freeText
            case "github_issue": .githubIssue
            case "github_pull_request": .githubPullRequest
            case "media_content": .mediaContent
            case "uploaded_text_file": .uploadedTextFile
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .repository: "repository"
        case .githubFile: "github_file"
        case .freeText: "free_text"
        case .githubIssue: "github_issue"
        case .githubPullRequest: "github_pull_request"
        case .mediaContent: "media_content"
        case .uploadedTextFile: "uploaded_text_file"
        case .other(let value): value
        }
    }
}

extension GitHub.CopilotSpaceResource {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case githubFile
        case freeText
        case githubIssue
        case githubPullRequest
        case mediaContent
        case uploadedTextFile
        case other(Swift.String)
    }
}
