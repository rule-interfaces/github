public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts9.Applications.Token {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scoped: Scoped.Interface, Sendable {
        public protocol Interface {
            func create(clientId: Swift.String, _ request: GitHubContracts9.Applications.Token.Scoped.Request.Create) async throws(GitHub.Failure) -> GitHub.Authorization
        }
    }
}

extension GitHubContracts9.Applications.Token.Scoped: HTTP.Interface {}

extension GitHubContracts9.Applications.Token.Scoped.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "applications"
        \.clientId
        "token/scoped"
        HTTP.Body.json(GitHubContracts9.Applications.Token.Scoped.Request.Create.self)
    }
}

extension GitHubContracts9.Applications.Token.Scoped {
    public enum Request {}
}

extension GitHubContracts9.Applications.Token.Scoped.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accessToken: Swift.String
        public var target: Swift.String?
        public var targetId: Int64?
        public var repositories: [Swift.String]?
        public var repositoryIds: [Int64]?
        public var permissions: GitHub.AppPermissions?

        public init(
            accessToken: Swift.String,
            target: Swift.String? = nil,
            targetId: Int64? = nil,
            repositories: [Swift.String]? = nil,
            repositoryIds: [Int64]? = nil,
            permissions: GitHub.AppPermissions? = nil
        ) {
            self.accessToken = accessToken
            self.target = target
            self.targetId = targetId
            self.repositories = repositories
            self.repositoryIds = repositoryIds
            self.permissions = permissions
        }
    }
}
