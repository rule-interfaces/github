public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts7.Repos.Properties {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Values: Values.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> [GitHub.CustomPropertyValue]
            func update(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts7.Repos.Properties.Values.Request.Update) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts7.Repos.Properties.Values: HTTP.Interface {}

extension GitHubContracts7.Repos.Properties.Values.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "properties/values"
    }
}

extension GitHubContracts7.Repos.Properties.Values.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "properties/values"
        HTTP.Body.json(GitHubContracts7.Repos.Properties.Values.Request.Update.self)
    }
}

extension GitHubContracts7.Repos.Properties.Values {
    public enum Request {}
}

extension GitHubContracts7.Repos.Properties.Values.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var properties: [GitHub.CustomPropertyValue]

        public init(properties: [GitHub.CustomPropertyValue]) {
            self.properties = properties
        }
    }
}
