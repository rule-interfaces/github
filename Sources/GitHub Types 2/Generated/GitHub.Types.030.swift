public import Coder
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
    public struct CopilotSpace: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var number: Int64
        public var name: Swift.String
        public var baseRole: GitHub.CopilotSpace.BaseRole
        public var owner: GitHub.CopilotSpace.Owner
        public var creator: GitHub.SimpleUser
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var apiUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var description: Swift.String?
        public var generalInstructions: Swift.String?
        public var resourcesAttributes: [GitHub.CopilotSpace.ResourcesAttributes]?

        public init(
            id: Int64,
            number: Int64,
            name: Swift.String,
            baseRole: GitHub.CopilotSpace.BaseRole,
            owner: GitHub.CopilotSpace.Owner,
            creator: GitHub.SimpleUser,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            apiUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            description: Swift.String? = nil,
            generalInstructions: Swift.String? = nil,
            resourcesAttributes: [GitHub.CopilotSpace.ResourcesAttributes]? = nil
        ) {
            self.id = id
            self.number = number
            self.name = name
            self.baseRole = baseRole
            self.owner = owner
            self.creator = creator
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.htmlUrl = htmlUrl
            self.apiUrl = apiUrl
            self.description = description
            self.generalInstructions = generalInstructions
            self.resourcesAttributes = resourcesAttributes
        }
    }
}

extension GitHub.CopilotSpace.BaseRole {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "reader": .reader
            case "writer": .writer
            case "admin": .admin
            case "no_access": .noAccess
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .reader: "reader"
        case .writer: "writer"
        case .admin: "admin"
        case .noAccess: "no_access"
        case .other(let value): value
        }
    }
}

extension GitHub.CopilotSpace.Owner {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject
                    && GitHub.has(
                        json,
                        [
                            "avatar_url",
                            "events_url",
                            "followers_url",
                            "following_url",
                            "gists_url",
                            "html_url",
                            "id",
                            "node_id",
                            "login",
                            "organizations_url",
                            "received_events_url",
                            "repos_url",
                            "site_admin",
                            "starred_url",
                            "subscriptions_url",
                            "type",
                            "url",
                        ]
                    )
                {
                    return .simpleUser(try GitHub.SimpleUser.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["login", "url", "id", "node_id", "repos_url", "events_url", "hooks_url", "issues_url", "members_url", "public_members_url", "avatar_url"]) {
                    return .organizationSimple(try GitHub.OrganizationSimple.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .simpleUser(let value): try GitHub.SimpleUser.coder.json(value)
                case .organizationSimple(let value): try GitHub.OrganizationSimple.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.CopilotSpace.ResourcesAttributes.ResourceType {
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

extension GitHub.CopilotSpace.ResourcesAttributes {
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

extension GitHub.CopilotSpace.ResourcesAttributes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var repositoryId: Int64?
        public var filePath: Swift.String?
        public var text: Swift.String?
        public var name: Swift.String?
        public var number: Int64?
        public var copilotChatAttachmentId: Int64?
        public var mediaType: Swift.String?
        public var url: Swift.String?
        public var height: Int64?
        public var width: Int64?

        public init(
            repositoryId: Int64? = nil,
            filePath: Swift.String? = nil,
            text: Swift.String? = nil,
            name: Swift.String? = nil,
            number: Int64? = nil,
            copilotChatAttachmentId: Int64? = nil,
            mediaType: Swift.String? = nil,
            url: Swift.String? = nil,
            height: Int64? = nil,
            width: Int64? = nil
        ) {
            self.repositoryId = repositoryId
            self.filePath = filePath
            self.text = text
            self.name = name
            self.number = number
            self.copilotChatAttachmentId = copilotChatAttachmentId
            self.mediaType = mediaType
            self.url = url
            self.height = height
            self.width = width
        }
    }
}

extension GitHub.CopilotSpace {
    public enum BaseRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reader
        case writer
        case admin
        case noAccess
        case other(Swift.String)
    }
}

extension GitHub.CopilotSpace {
    public enum Owner: Hashable, Sendable, JSON.Coded {
        indirect case simpleUser(GitHub.SimpleUser)
        indirect case organizationSimple(GitHub.OrganizationSimple)
        case other(JSON)
    }
}

extension GitHub.CopilotSpace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourcesAttributes: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var resourceType: GitHub.CopilotSpace.ResourcesAttributes.ResourceType?
        public var copilotChatAttachmentId: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: GitHub.CopilotSpace.ResourcesAttributes.Metadata?

        public init(
            id: Int64? = nil,
            resourceType: GitHub.CopilotSpace.ResourcesAttributes.ResourceType? = nil,
            copilotChatAttachmentId: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: GitHub.CopilotSpace.ResourcesAttributes.Metadata? = nil
        ) {
            self.id = id
            self.resourceType = resourceType
            self.copilotChatAttachmentId = copilotChatAttachmentId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.metadata = metadata
        }
    }
}
