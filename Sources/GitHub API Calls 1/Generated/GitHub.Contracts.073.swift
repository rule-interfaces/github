public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Notifications {
    public struct Thread: Sendable {
        package let contract: GitHubContracts.API
        package let threadId: Int64
    }
}

extension GitHub.Path.Notifications {
    public func thread(_ threadId: Int64) -> GitHub.Path.Notifications.Thread { .init(contract: contract, threadId: threadId) }
}

extension GitHub.Path.Notifications.Thread {
    public func get() async throws(GitHub.Failure) -> GitHub.Thread { try await self.contract.notifications.threads.get(threadId: self.threadId) }

    public func update() async throws(GitHub.Failure) { try await self.contract.notifications.threads.update(threadId: self.threadId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.notifications.threads.delete(threadId: self.threadId) }
}
