public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types

extension GitHub.Path.Repos.Item.Issue {
    public struct Issue: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
        package let issueId: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue {
    public func issue(_ issueId: Int64) -> GitHub.Path.Repos.Item.Issue.Issue { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber, issueId: issueId) }
}

extension GitHub.Path.Repos.Item.Issue.Issue {
    public func delete() async throws(GitHub.Failure) -> GitHub.Issue {
        try await self.contract.repos.issues.relatesTo.delete(owner: self.owner, repo: self.repo, issueNumber: self.issueNumber, issueId: self.issueId)
    }
}
