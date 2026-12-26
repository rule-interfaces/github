public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts2.Orgs.Dependabot.RepositoryAccess {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DefaultLevel: DefaultLevel.Interface, Sendable {
        public protocol Interface {
            func replace(org: Swift.String, _ request: GitHubContracts2.Orgs.Dependabot.RepositoryAccess.DefaultLevel.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.Dependabot.RepositoryAccess.DefaultLevel: HTTP.Interface {}

extension GitHubContracts2.Orgs.Dependabot.RepositoryAccess.DefaultLevel.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "dependabot/repository-access/default-level"
        HTTP.Body.json(GitHubContracts2.Orgs.Dependabot.RepositoryAccess.DefaultLevel.Request.Replace.self)
    }
}

extension GitHubContracts2.Orgs.Dependabot.RepositoryAccess.DefaultLevel {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Dependabot.RepositoryAccess.DefaultLevel.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var defaultLevel: GitHubContracts2.Orgs.Dependabot.RepositoryAccess.DefaultLevel.Request.Replace.DefaultLevel

        public init(defaultLevel: GitHubContracts2.Orgs.Dependabot.RepositoryAccess.DefaultLevel.Request.Replace.DefaultLevel) {
            self.defaultLevel = defaultLevel
        }
    }
}

extension GitHubContracts2.Orgs.Dependabot.RepositoryAccess.DefaultLevel.Request.Replace.DefaultLevel {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "internal": .`internal`
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .`public`: "public"
        case .`internal`: "internal"
        case .other(let value): value
        }
    }
}

extension GitHubContracts2.Orgs.Dependabot.RepositoryAccess.DefaultLevel.Request.Replace {
    public enum DefaultLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `internal`
        case other(Swift.String)
    }
}
