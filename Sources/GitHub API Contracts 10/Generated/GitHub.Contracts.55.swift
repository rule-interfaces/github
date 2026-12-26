public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts10.Users.CopilotSpaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            func get(username: Swift.String, spaceNumber: Int64) async throws(GitHub.Failure) -> GitHubContracts10.Users.CopilotSpaces.Resources.Reply.GetUsernameSpaceNumber
            func create(
                username: Swift.String,
                spaceNumber: Int64,
                _ request: GitHubContracts10.Users.CopilotSpaces.Resources.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.CopilotSpaceResource>
            func get(username: Swift.String, spaceNumber: Int64, spaceResourceId: Int64) async throws(GitHub.Failure) -> GitHub.CopilotSpaceResource
            func replace(
                username: Swift.String,
                spaceNumber: Int64,
                spaceResourceId: Int64,
                _ request: GitHubContracts10.Users.CopilotSpaces.Resources.Request.Replace
            ) async throws(GitHub.Failure) -> GitHub.CopilotSpaceResource
            func delete(username: Swift.String, spaceNumber: Int64, spaceResourceId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts10.Users.CopilotSpaces.Resources: HTTP.Interface {}

extension GitHubContracts10.Users.CopilotSpaces.Resources.GetUsernameSpaceNumber: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "copilot-spaces"
        \.spaceNumber
        "resources"
    }
}

extension GitHubContracts10.Users.CopilotSpaces.Resources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "users"
        \.username
        "copilot-spaces"
        \.spaceNumber
        "resources"
        HTTP.Body.json(GitHubContracts10.Users.CopilotSpaces.Resources.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<GitHub.CopilotSpaceResource.Codec>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(GitHub.CopilotSpaceResource.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.Users.CopilotSpaces.Resources.GetUsernameSpaceNumberSpaceResourceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "copilot-spaces"
        \.spaceNumber
        "resources"
        \.spaceResourceId
    }
}

extension GitHubContracts10.Users.CopilotSpaces.Resources.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "users"
        \.username
        "copilot-spaces"
        \.spaceNumber
        "resources"
        \.spaceResourceId
        HTTP.Body.json(GitHubContracts10.Users.CopilotSpaces.Resources.Request.Replace.self)
    }
}

extension GitHubContracts10.Users.CopilotSpaces.Resources.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "users"
        \.username
        "copilot-spaces"
        \.spaceNumber
        "resources"
        \.spaceResourceId
    }
}

extension GitHubContracts10.Users.CopilotSpaces.Resources {
    public enum Request {}
}

extension GitHubContracts10.Users.CopilotSpaces.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var resourceType: GitHubContracts10.Users.CopilotSpaces.Resources.Request.Create.ResourceType
        public var metadata: JSON

        public init(resourceType: GitHubContracts10.Users.CopilotSpaces.Resources.Request.Create.ResourceType, metadata: JSON) {
            self.resourceType = resourceType
            self.metadata = metadata
        }
    }
}

extension GitHubContracts10.Users.CopilotSpaces.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var metadata: JSON?

        public init(metadata: JSON? = nil) {
            self.metadata = metadata
        }
    }
}

extension GitHubContracts10.Users.CopilotSpaces.Resources {
    public enum Reply {}
}

extension GitHubContracts10.Users.CopilotSpaces.Resources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUsernameSpaceNumber: Hashable, Sendable, JSON.Coded {
        public var resources: [GitHub.CopilotSpaceResource]

        public init(resources: [GitHub.CopilotSpaceResource]) {
            self.resources = resources
        }
    }
}

extension GitHubContracts10.Users.CopilotSpaces.Resources.Request.Create.ResourceType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "repository": .repository
            case "github_file": .githubFile
            case "free_text": .freeText
            case "github_issue": .githubIssue
            case "github_pull_request": .githubPullRequest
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
        case .other(let value): value
        }
    }
}

extension GitHubContracts10.Users.CopilotSpaces.Resources.Request.Create {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case githubFile
        case freeText
        case githubIssue
        case githubPullRequest
        case other(Swift.String)
    }
}
