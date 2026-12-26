public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts9.Applications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Grant: Grant.Interface, Sendable {
        public protocol Interface {
            func delete(clientId: Swift.String, _ request: GitHubContracts9.Applications.Grant.Request.Delete) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Applications.Grant: HTTP.Interface {}

extension GitHubContracts9.Applications.Grant.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "applications"
        \.clientId
        "grant"
        HTTP.Body.json(GitHubContracts9.Applications.Grant.Request.Delete.self)
    }
}

extension GitHubContracts9.Applications.Grant {
    public enum Request {}
}

extension GitHubContracts9.Applications.Grant.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var accessToken: Swift.String

        public init(accessToken: Swift.String) {
            self.accessToken = accessToken
        }
    }
}
