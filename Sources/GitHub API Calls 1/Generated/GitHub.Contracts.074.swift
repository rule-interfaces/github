public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Notifications.Thread {
    public struct Subscription: Sendable {
        package let contract: GitHubContracts.API
        package let threadId: Int64
    }
}

extension GitHub.Path.Notifications.Thread {
    public var subscription: GitHub.Path.Notifications.Thread.Subscription { .init(contract: contract, threadId: threadId) }
}

extension GitHub.Path.Notifications.Thread.Subscription {
    public func get() async throws(GitHub.Failure) -> GitHub.ThreadSubscription { try await self.contract.notifications.threads.subscription.get(threadId: self.threadId) }

    public func replace(ignored: Bool? = nil) async throws(GitHub.Failure) -> GitHub.ThreadSubscription {
        try await self.contract.notifications.threads.subscription.replace(threadId: self.threadId, GitHubContracts9.Notifications.Threads.Subscription.Request.Replace(ignored: ignored))
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.notifications.threads.subscription.delete(threadId: self.threadId) }
}
