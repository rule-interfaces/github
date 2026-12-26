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

extension GitHubContracts7.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscription: Subscription.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.RepositorySubscription
            func replace(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts7.Repos.Subscription.Request.Replace) async throws(GitHub.Failure) -> GitHub.RepositorySubscription
            func delete(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts7.Repos.Subscription: HTTP.Interface {}

extension GitHubContracts7.Repos.Subscription.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "subscription"
    }
}

extension GitHubContracts7.Repos.Subscription.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "subscription"
        HTTP.Body.json(GitHubContracts7.Repos.Subscription.Request.Replace.self)
    }
}

extension GitHubContracts7.Repos.Subscription.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "subscription"
    }
}

extension GitHubContracts7.Repos.Subscription {
    public enum Request {}
}

extension GitHubContracts7.Repos.Subscription.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var subscribed: Bool?
        public var ignored: Bool?

        public init(subscribed: Bool? = nil, ignored: Bool? = nil) {
            self.subscribed = subscribed
            self.ignored = ignored
        }
    }
}
