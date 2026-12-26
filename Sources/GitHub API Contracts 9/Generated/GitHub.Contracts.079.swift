public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts9.Notifications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Threads: Threads.Interface, Sendable {
        public protocol Interface {
            var subscription: GitHubContracts9.Notifications.Threads.Subscription { get }
            func get(threadId: Int64) async throws(GitHub.Failure) -> GitHub.Thread
            func update(threadId: Int64) async throws(GitHub.Failure)
            func delete(threadId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Notifications.Threads: HTTP.Interface {}

extension GitHubContracts9.Notifications.Threads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "notifications/threads"
        \.threadId
    }
}

extension GitHubContracts9.Notifications.Threads.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "notifications/threads"
        \.threadId
    }
}

extension GitHubContracts9.Notifications.Threads.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "notifications/threads"
        \.threadId
    }
}
