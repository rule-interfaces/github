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

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contexts: Contexts.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String, branch: Swift.String) async throws(GitHub.Failure) -> [Swift.String]
            func create(
                owner: Swift.String,
                repo: Swift.String,
                branch: Swift.String,
                _ request: GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Request.CreateBody
            ) async throws(GitHub.Failure) -> [Swift.String]
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                branch: Swift.String,
                _ request: GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Request.ReplaceBody
            ) async throws(GitHub.Failure) -> [Swift.String]
            func delete(owner: Swift.String, repo: Swift.String, branch: Swift.String) async throws(GitHub.Failure) -> [Swift.String]
        }
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts: HTTP.Interface {}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 3)
        "protection/required_status_checks/contexts"
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 3)
        "protection/required_status_checks/contexts"
        HTTP.Body.json(GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Request.CreateBody.self)
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 3)
        "protection/required_status_checks/contexts"
        HTTP.Body.json(GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Request.ReplaceBody.self)
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 3)
        "protection/required_status_checks/contexts"
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts {
    public enum Request {}
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case object(GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Request.CreateBody.Object)
        indirect case list([Swift.String])
        case other(JSON)
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
        indirect case object(GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Request.ReplaceBody.Object)
        indirect case list([Swift.String])
        case other(JSON)
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Request.CreateBody {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["contexts"]) {
                    return .object(try GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Request.CreateBody.Object.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Swift.String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Request.CreateBody.Object.coder.json(value)
                case .list(let value): try JSON.Array(Swift.String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var contexts: [Swift.String]

        public init(contexts: [Swift.String]) {
            self.contexts = contexts
        }
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Request.ReplaceBody {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["contexts"]) {
                    return .object(try GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Request.ReplaceBody.Object.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Swift.String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Request.ReplaceBody.Object.coder.json(value)
                case .list(let value): try JSON.Array(Swift.String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Request.ReplaceBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var contexts: [Swift.String]

        public init(contexts: [Swift.String]) {
            self.contexts = contexts
        }
    }
}
