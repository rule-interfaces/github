public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts4.Repos.Branches.Protection.Restrictions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String, branch: Swift.String) async throws(GitHub.Failure) -> [GitHub.Team]
            func create(
                owner: Swift.String,
                repo: Swift.String,
                branch: Swift.String,
                _ request: GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Request.CreateBody
            ) async throws(GitHub.Failure) -> [GitHub.Team]
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                branch: Swift.String,
                _ request: GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Request.ReplaceBody
            ) async throws(GitHub.Failure) -> [GitHub.Team]
            func delete(owner: Swift.String, repo: Swift.String, branch: Swift.String) async throws(GitHub.Failure) -> [GitHub.Team]
        }
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams: HTTP.Interface {}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 3)
        "protection/restrictions/teams"
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 3)
        "protection/restrictions/teams"
        HTTP.Body.json(GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Request.CreateBody.self)
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 3)
        "protection/restrictions/teams"
        HTTP.Body.json(GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Request.ReplaceBody.self)
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 3)
        "protection/restrictions/teams"
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams {
    public enum Request {}
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case object(GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Request.CreateBody.Object)
        indirect case list([Swift.String])
        case other(JSON)
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
        indirect case object(GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Request.ReplaceBody.Object)
        indirect case list([Swift.String])
        case other(JSON)
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Request.CreateBody {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["teams"]) { return .object(try GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Request.CreateBody.Object.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Swift.String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Request.CreateBody.Object.coder.json(value)
                case .list(let value): try JSON.Array(Swift.String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var teams: [Swift.String]

        public init(teams: [Swift.String]) {
            self.teams = teams
        }
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Request.ReplaceBody {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["teams"]) {
                    return .object(try GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Request.ReplaceBody.Object.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Swift.String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Request.ReplaceBody.Object.coder.json(value)
                case .list(let value): try JSON.Array(Swift.String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Request.ReplaceBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var teams: [Swift.String]

        public init(teams: [Swift.String]) {
            self.teams = teams
        }
    }
}
