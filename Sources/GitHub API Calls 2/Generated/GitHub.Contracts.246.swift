public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types

extension GitHub.Path.Repos.Item.Issues {
    public struct Event: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let eventId: Int64
    }
}

extension GitHub.Path.Repos.Item.Issues {
    public func event(_ eventId: Int64) -> GitHub.Path.Repos.Item.Issues.Event { .init(contract: contract, owner: owner, repo: repo, eventId: eventId) }
}

extension GitHub.Path.Repos.Item.Issues.Event {
    public func get() async throws(GitHub.Failure) -> GitHub.IssueEvent { try await self.contract.repos.issues.events.get(owner: self.owner, repo: self.repo, eventId: self.eventId) }
}
