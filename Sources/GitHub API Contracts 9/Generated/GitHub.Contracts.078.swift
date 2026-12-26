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

extension GitHubContracts9.Notifications.Threads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscription: Subscription.Interface, Sendable {
        public protocol Interface {
            func get(threadId: Int64) async throws(GitHub.Failure) -> GitHub.ThreadSubscription
            func replace(threadId: Int64, _ request: GitHubContracts9.Notifications.Threads.Subscription.Request.Replace) async throws(GitHub.Failure) -> GitHub.ThreadSubscription
            func delete(threadId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Notifications.Threads.Subscription: HTTP.Interface {}

extension GitHubContracts9.Notifications.Threads.Subscription.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "notifications/threads"
        \.threadId
        "subscription"
    }
}

extension GitHubContracts9.Notifications.Threads.Subscription.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "notifications/threads"
        \.threadId
        "subscription"
        HTTP.Body.json(GitHubContracts9.Notifications.Threads.Subscription.Request.Replace.self)
    }
}

extension GitHubContracts9.Notifications.Threads.Subscription.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "notifications/threads"
        \.threadId
        "subscription"
    }
}

extension GitHubContracts9.Notifications.Threads.Subscription {
    public enum Request {}
}

extension GitHubContracts9.Notifications.Threads.Subscription.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var ignored: Bool?

        public init(ignored: Bool? = nil) {
            self.ignored = ignored
        }
    }
}
