public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types

extension GitHub.Path.Repos.Item.Issue.SubIssues {
    public struct Priority: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue.SubIssues {
    public var priority: GitHub.Path.Repos.Item.Issue.SubIssues.Priority { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber) }
}

extension GitHub.Path.Repos.Item.Issue.SubIssues.Priority {
    public func update(subIssueId: Int64, afterId: Int64? = nil, beforeId: Int64? = nil) async throws(GitHub.Failure) -> GitHub.Issue {
        try await self.contract.repos.issues.subIssues.priority.update(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.SubIssues.Priority.Request.Update(subIssueId: subIssueId, afterId: afterId, beforeId: beforeId)
        )
    }
}
