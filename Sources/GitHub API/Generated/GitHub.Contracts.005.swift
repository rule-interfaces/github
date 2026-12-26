public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types

extension GitHub.Path.Repos.Item {
    public struct Assignee: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let assignee: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public func assignee(_ assignee: Swift.String) -> GitHub.Path.Repos.Item.Assignee { .init(contract: contract, owner: owner, repo: repo, assignee: assignee) }
}

extension GitHub.Path.Repos.Item.Assignee {
    public func get() async throws(GitHub.Failure) { try await self.contract.repos.assignees.get(owner: self.owner, repo: self.repo, assignee: self.assignee) }
}
