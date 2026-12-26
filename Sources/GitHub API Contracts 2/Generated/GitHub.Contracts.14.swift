import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts2.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CopilotSpaces: CopilotSpaces.Interface, Sendable {
        public protocol Interface {
            var collaborators: GitHubContracts2.Orgs.CopilotSpaces.Collaborators { get }
            var resources: GitHubContracts2.Orgs.CopilotSpaces.Resources { get }
            func get(
                org: Swift.String,
                _ query: GitHubContracts2.Orgs.CopilotSpaces.Request.GetOrgQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.CopilotSpaces.Reply.GetOrgQueryHeaders, GitHubContracts2.Orgs.CopilotSpaces.Reply.GetOrgQuery>
            func create(org: Swift.String, _ request: GitHubContracts2.Orgs.CopilotSpaces.Request.Create) async throws(GitHub.Failure) -> GitHub.CopilotSpace
            func get(org: Swift.String, spaceNumber: Int64) async throws(GitHub.Failure) -> GitHub.CopilotSpace
            func replace(org: Swift.String, spaceNumber: Int64, _ request: GitHubContracts2.Orgs.CopilotSpaces.Request.Replace) async throws(GitHub.Failure) -> GitHub.CopilotSpace
            func delete(org: Swift.String, spaceNumber: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces: HTTP.Interface {}

extension GitHubContracts2.Orgs.CopilotSpaces.GetOrgQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "copilot-spaces"
        HTTP.Query.form(GitHubContracts2.Orgs.CopilotSpaces.Request.GetOrgQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts2.Orgs.CopilotSpaces.Reply.GetOrgQueryHeaders>,
                HTTP.Reply.JSON<GitHubContracts2.Orgs.CopilotSpaces.Reply.GetOrgQuery.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts2.Orgs.CopilotSpaces.Reply.GetOrgQueryHeaders.self), HTTP.Reply.JSON(GitHubContracts2.Orgs.CopilotSpaces.Reply.GetOrgQuery.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "copilot-spaces"
        HTTP.Body.json(GitHubContracts2.Orgs.CopilotSpaces.Request.Create.self)
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.GetOrgSpaceNumber: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "copilot-spaces"
        \.spaceNumber
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "copilot-spaces"
        \.spaceNumber
        HTTP.Body.json(GitHubContracts2.Orgs.CopilotSpaces.Request.Replace.self)
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "copilot-spaces"
        \.spaceNumber
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces {
    public enum Request {}
}

extension GitHubContracts2.Orgs.CopilotSpaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetOrgQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var before: Swift.String?
        public var after: Swift.String?

        public init(perPage: Int64? = nil, before: Swift.String? = nil, after: Swift.String? = nil) {
            self.perPage = perPage
            self.before = before
            self.after = after
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var description: Swift.String?
        public var generalInstructions: Swift.String?
        public var baseRole: GitHubContracts2.Orgs.CopilotSpaces.Request.Create.BaseRole?
        public var resourcesAttributes: [GitHubContracts2.Orgs.CopilotSpaces.Request.Create.ResourcesAttributes]?

        public init(
            name: Swift.String,
            description: Swift.String? = nil,
            generalInstructions: Swift.String? = nil,
            baseRole: GitHubContracts2.Orgs.CopilotSpaces.Request.Create.BaseRole? = nil,
            resourcesAttributes: [GitHubContracts2.Orgs.CopilotSpaces.Request.Create.ResourcesAttributes]? = nil
        ) {
            self.name = name
            self.description = description
            self.generalInstructions = generalInstructions
            self.baseRole = baseRole
            self.resourcesAttributes = resourcesAttributes
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var description: Swift.String?
        public var generalInstructions: Swift.String?
        public var baseRole: GitHubContracts2.Orgs.CopilotSpaces.Request.Replace.BaseRole?
        public var resourcesAttributes: [GitHubContracts2.Orgs.CopilotSpaces.Request.Replace.ResourcesAttributes]?

        public init(
            name: Swift.String? = nil,
            description: Swift.String? = nil,
            generalInstructions: Swift.String? = nil,
            baseRole: GitHubContracts2.Orgs.CopilotSpaces.Request.Replace.BaseRole? = nil,
            resourcesAttributes: [GitHubContracts2.Orgs.CopilotSpaces.Request.Replace.ResourcesAttributes]? = nil
        ) {
            self.name = name
            self.description = description
            self.generalInstructions = generalInstructions
            self.baseRole = baseRole
            self.resourcesAttributes = resourcesAttributes
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.CopilotSpaces.Reply {
    public struct GetOrgQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrgQuery: Hashable, Sendable, JSON.Coded {
        public var spaces: [GitHub.CopilotSpace]

        public init(spaces: [GitHub.CopilotSpace]) {
            self.spaces = spaces
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Reply.GetOrgQueryHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Reply.GetOrgQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Request.Create.BaseRole {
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

extension GitHubContracts2.Orgs.CopilotSpaces.Request.Create.ResourcesAttributes.ResourceType {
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

extension GitHubContracts2.Orgs.CopilotSpaces.Request.Create.ResourcesAttributes {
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

extension GitHubContracts2.Orgs.CopilotSpaces.Request.Create.ResourcesAttributes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var repositoryId: Int64?
        public var filePath: Swift.String?
        public var text: Swift.String?
        public var name: Swift.String?
        public var number: Int64?

        public init(repositoryId: Int64? = nil, filePath: Swift.String? = nil, text: Swift.String? = nil, name: Swift.String? = nil, number: Int64? = nil) {
            self.repositoryId = repositoryId
            self.filePath = filePath
            self.text = text
            self.name = name
            self.number = number
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Request.Create {
    public enum BaseRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reader
        case writer
        case admin
        case noAccess
        case other(Swift.String)
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourcesAttributes: Hashable, Sendable, JSON.Coded {
        public var resourceType: GitHubContracts2.Orgs.CopilotSpaces.Request.Create.ResourcesAttributes.ResourceType?
        public var metadata: GitHubContracts2.Orgs.CopilotSpaces.Request.Create.ResourcesAttributes.Metadata?

        public init(
            resourceType: GitHubContracts2.Orgs.CopilotSpaces.Request.Create.ResourcesAttributes.ResourceType? = nil,
            metadata: GitHubContracts2.Orgs.CopilotSpaces.Request.Create.ResourcesAttributes.Metadata? = nil
        ) {
            self.resourceType = resourceType
            self.metadata = metadata
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Request.Replace.BaseRole {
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

extension GitHubContracts2.Orgs.CopilotSpaces.Request.Replace.ResourcesAttributes.ResourceType {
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

extension GitHubContracts2.Orgs.CopilotSpaces.Request.Replace.ResourcesAttributes {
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

extension GitHubContracts2.Orgs.CopilotSpaces.Request.Replace.ResourcesAttributes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var repositoryId: Int64?
        public var filePath: Swift.String?
        public var text: Swift.String?
        public var name: Swift.String?
        public var number: Int64?

        public init(repositoryId: Int64? = nil, filePath: Swift.String? = nil, text: Swift.String? = nil, name: Swift.String? = nil, number: Int64? = nil) {
            self.repositoryId = repositoryId
            self.filePath = filePath
            self.text = text
            self.name = name
            self.number = number
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Request.Replace {
    public enum BaseRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reader
        case writer
        case admin
        case noAccess
        case other(Swift.String)
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourcesAttributes: Hashable, Sendable, JSON.Coded {
        public var resourceType: GitHubContracts2.Orgs.CopilotSpaces.Request.Replace.ResourcesAttributes.ResourceType?
        public var metadata: GitHubContracts2.Orgs.CopilotSpaces.Request.Replace.ResourcesAttributes.Metadata?

        public init(
            resourceType: GitHubContracts2.Orgs.CopilotSpaces.Request.Replace.ResourcesAttributes.ResourceType? = nil,
            metadata: GitHubContracts2.Orgs.CopilotSpaces.Request.Replace.ResourcesAttributes.Metadata? = nil
        ) {
            self.resourceType = resourceType
            self.metadata = metadata
        }
    }
}
