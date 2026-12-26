public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts6.Repos.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assignees: Assignees.Interface, Sendable {
        public protocol Interface {
            func create(owner: Swift.String, repo: Swift.String, issueNumber: Int64, _ request: GitHubContracts6.Repos.Issues.Assignees.Request.Create) async throws(GitHub.Failure) -> GitHub.Issue
            func delete(owner: Swift.String, repo: Swift.String, issueNumber: Int64, _ request: GitHubContracts6.Repos.Issues.Assignees.Request.Delete) async throws(GitHub.Failure) -> GitHub.Issue
            func get(owner: Swift.String, repo: Swift.String, issueNumber: Int64, assignee: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts6.Repos.Issues.Assignees: HTTP.Interface {}

extension GitHubContracts6.Repos.Issues.Assignees.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "assignees"
        HTTP.Body.json(GitHubContracts6.Repos.Issues.Assignees.Request.Create.self)
    }
}

extension GitHubContracts6.Repos.Issues.Assignees.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("repos/{}/{}/issues/comments/{}")
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "assignees"
        HTTP.Body.json(GitHubContracts6.Repos.Issues.Assignees.Request.Delete.self)
    }
}

extension GitHubContracts6.Repos.Issues.Assignees.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/issues/comments/{}/reactions")
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "assignees"
        \.assignee
    }
}

extension GitHubContracts6.Repos.Issues.Assignees {
    public enum Request {}
}

extension GitHubContracts6.Repos.Issues.Assignees.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var assignees: [GitHubContracts6.Repos.Issues.Assignees.Request.Create.Assignees]?

        public init(assignees: [GitHubContracts6.Repos.Issues.Assignees.Request.Create.Assignees]? = nil) {
            self.assignees = assignees
        }
    }
}

extension GitHubContracts6.Repos.Issues.Assignees.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var assignees: [Swift.String]?

        public init(assignees: [Swift.String]? = nil) {
            self.assignees = assignees
        }
    }
}

extension GitHubContracts6.Repos.Issues.Assignees.Request.Create.Assignees.Object.Confidence {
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

extension GitHubContracts6.Repos.Issues.Assignees.Request.Create.Assignees.Object {
    public enum Confidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(Swift.String)
    }
}

extension GitHubContracts6.Repos.Issues.Assignees.Request.Create.Assignees {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["login"]) { return .object(try GitHubContracts6.Repos.Issues.Assignees.Request.Create.Assignees.Object.coder.parse(json: json)) }
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Swift.String.coder.json(value)
                case .object(let value): try GitHubContracts6.Repos.Issues.Assignees.Request.Create.Assignees.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts6.Repos.Issues.Assignees.Request.Create.Assignees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String
        public var rationale: Swift.String?
        public var suggest: Bool?
        public var confidence: GitHubContracts6.Repos.Issues.Assignees.Request.Create.Assignees.Object.Confidence?

        public init(login: Swift.String, rationale: Swift.String? = nil, suggest: Bool? = nil, confidence: GitHubContracts6.Repos.Issues.Assignees.Request.Create.Assignees.Object.Confidence? = nil) {
            self.login = login
            self.rationale = rationale
            self.suggest = suggest
            self.confidence = confidence
        }
    }
}

extension GitHubContracts6.Repos.Issues.Assignees.Request.Create {
    public enum Assignees: Hashable, Sendable, JSON.Coded {
        indirect case text(Swift.String)
        indirect case object(GitHubContracts6.Repos.Issues.Assignees.Request.Create.Assignees.Object)
        case other(JSON)
    }
}
