public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts9.Applications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            var scoped: GitHubContracts9.Applications.Token.Scoped { get }
            func create(clientId: Swift.String, _ request: GitHubContracts9.Applications.Token.Request.Create) async throws(GitHub.Failure) -> GitHub.Authorization
            func update(clientId: Swift.String, _ request: GitHubContracts9.Applications.Token.Request.Update) async throws(GitHub.Failure) -> GitHub.Authorization
            func delete(clientId: Swift.String, _ request: GitHubContracts9.Applications.Token.Request.Delete) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Applications.Token: HTTP.Interface {}

extension GitHubContracts9.Applications.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "applications"
        \.clientId
        "token"
        HTTP.Body.json(GitHubContracts9.Applications.Token.Request.Create.self)
    }
}

extension GitHubContracts9.Applications.Token.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "applications"
        \.clientId
        "token"
        HTTP.Body.json(GitHubContracts9.Applications.Token.Request.Update.self)
    }
}

extension GitHubContracts9.Applications.Token.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "applications"
        \.clientId
        "token"
        HTTP.Body.json(GitHubContracts9.Applications.Token.Request.Delete.self)
    }
}

extension GitHubContracts9.Applications.Token {
    public enum Request {}
}

extension GitHubContracts9.Applications.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accessToken: Swift.String

        public init(accessToken: Swift.String) {
            self.accessToken = accessToken
        }
    }
}

extension GitHubContracts9.Applications.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var accessToken: Swift.String

        public init(accessToken: Swift.String) {
            self.accessToken = accessToken
        }
    }
}

extension GitHubContracts9.Applications.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var accessToken: Swift.String

        public init(accessToken: Swift.String) {
            self.accessToken = accessToken
        }
    }
}
