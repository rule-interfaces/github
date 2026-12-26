public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types

extension GitHub.Path.Repos.Item.Issue {
    public struct Assignees: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue {
    public var assignees: GitHub.Path.Repos.Item.Issue.Assignees { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber) }
}

extension GitHub.Path.Repos.Item.Issue.Assignees {
    public func create(assignees: [GitHubContracts6.Repos.Issues.Assignees.Request.Create.Assignees]? = nil) async throws(GitHub.Failure) -> GitHub.Issue {
        try await self.contract.repos.issues.assignees.create(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Assignees.Request.Create(assignees: assignees)
        )
    }

    public func delete(assignees: [Swift.String]? = nil) async throws(GitHub.Failure) -> GitHub.Issue {
        try await self.contract.repos.issues.assignees.delete(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Assignees.Request.Delete(assignees: assignees)
        )
    }
}
