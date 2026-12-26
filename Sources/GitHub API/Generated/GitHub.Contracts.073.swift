public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types

extension GitHub.Path.Repos.Item.Issue {
    public struct Assignee: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
        package let assignee: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Issue {
    public func assignee(_ assignee: Swift.String) -> GitHub.Path.Repos.Item.Issue.Assignee { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber, assignee: assignee) }
}

extension GitHub.Path.Repos.Item.Issue.Assignee {
    public func get() async throws(GitHub.Failure) { try await self.contract.repos.issues.assignees.get(owner: self.owner, repo: self.repo, issueNumber: self.issueNumber, assignee: self.assignee) }
}
