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

extension GitHubContracts2.Orgs.CopilotSpaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            func get(org: Swift.String, spaceNumber: Int64) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.CopilotSpaces.Resources.Reply.GetOrgSpaceNumber
            func create(
                org: Swift.String,
                spaceNumber: Int64,
                _ request: GitHubContracts2.Orgs.CopilotSpaces.Resources.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.CopilotSpaceResource>
            func get(org: Swift.String, spaceNumber: Int64, spaceResourceId: Int64) async throws(GitHub.Failure) -> GitHub.CopilotSpaceResource
            func replace(
                org: Swift.String,
                spaceNumber: Int64,
                spaceResourceId: Int64,
                _ request: GitHubContracts2.Orgs.CopilotSpaces.Resources.Request.Replace
            ) async throws(GitHub.Failure) -> GitHub.CopilotSpaceResource
            func delete(org: Swift.String, spaceNumber: Int64, spaceResourceId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Resources: HTTP.Interface {}

extension GitHubContracts2.Orgs.CopilotSpaces.Resources.GetOrgSpaceNumber: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "copilot-spaces"
        \.spaceNumber
        "resources"
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Resources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "copilot-spaces"
        \.spaceNumber
        "resources"
        HTTP.Body.json(GitHubContracts2.Orgs.CopilotSpaces.Resources.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<GitHub.CopilotSpaceResource.Codec>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(GitHub.CopilotSpaceResource.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Resources.GetOrgSpaceNumberSpaceResourceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "copilot-spaces"
        \.spaceNumber
        "resources"
        \.spaceResourceId
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Resources.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "copilot-spaces"
        \.spaceNumber
        "resources"
        \.spaceResourceId
        HTTP.Body.json(GitHubContracts2.Orgs.CopilotSpaces.Resources.Request.Replace.self)
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Resources.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "copilot-spaces"
        \.spaceNumber
        "resources"
        \.spaceResourceId
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Resources {
    public enum Request {}
}

extension GitHubContracts2.Orgs.CopilotSpaces.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var resourceType: GitHubContracts2.Orgs.CopilotSpaces.Resources.Request.Create.ResourceType
        public var metadata: JSON

        public init(resourceType: GitHubContracts2.Orgs.CopilotSpaces.Resources.Request.Create.ResourceType, metadata: JSON) {
            self.resourceType = resourceType
            self.metadata = metadata
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var metadata: JSON?

        public init(metadata: JSON? = nil) {
            self.metadata = metadata
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Resources {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.CopilotSpaces.Resources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrgSpaceNumber: Hashable, Sendable, JSON.Coded {
        public var resources: [GitHub.CopilotSpaceResource]

        public init(resources: [GitHub.CopilotSpaceResource]) {
            self.resources = resources
        }
    }
}

extension GitHubContracts2.Orgs.CopilotSpaces.Resources.Request.Create.ResourceType {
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

extension GitHubContracts2.Orgs.CopilotSpaces.Resources.Request.Create {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case githubFile
        case freeText
        case githubIssue
        case githubPullRequest
        case other(Swift.String)
    }
}
