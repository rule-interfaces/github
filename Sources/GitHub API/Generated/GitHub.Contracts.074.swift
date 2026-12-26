public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types

extension GitHub.Path.Repos.Item.Issue {
    public struct IssueField: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
        package let issueFieldId: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue {
    public func issueField(_ issueFieldId: Int64) -> GitHub.Path.Repos.Item.Issue.IssueField {
        .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber, issueFieldId: issueFieldId)
    }
}

extension GitHub.Path.Repos.Item.Issue.IssueField {
    public func delete() async throws(GitHub.Failure) {
        try await self.contract.repos.issues.issueFieldValues.delete(owner: self.owner, repo: self.repo, issueNumber: self.issueNumber, issueFieldId: self.issueFieldId)
    }
}
