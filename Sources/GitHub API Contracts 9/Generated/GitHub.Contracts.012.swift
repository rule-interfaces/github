public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts9.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revoke: Revoke.Interface, Sendable {
        public protocol Interface {
            func create(_ request: GitHubContracts9.Credentials.Revoke.Request.Create) async throws(GitHub.Failure) -> JSON
        }
    }
}

extension GitHubContracts9.Credentials.Revoke: HTTP.Interface {}

extension GitHubContracts9.Credentials.Revoke.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "credentials/revoke"
        HTTP.Body.json(GitHubContracts9.Credentials.Revoke.Request.Create.self)
    }
}

extension GitHubContracts9.Credentials.Revoke {
    public enum Request {}
}

extension GitHubContracts9.Credentials.Revoke.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var credentials: [Swift.String]

        public init(credentials: [Swift.String]) {
            self.credentials = credentials
        }
    }
}
