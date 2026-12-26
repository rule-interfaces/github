public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Issue {
    public struct Suggestion: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
        package let suggestionId: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue {
    public func suggestion(_ suggestionId: Int64) -> GitHub.Path.Repos.Item.Issue.Suggestion {
        .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber, suggestionId: suggestionId)
    }
}

extension GitHub.Path.Repos.Item.Issue.Suggestion {
    public func approve() async throws(GitHub.Failure) -> GitHub.IssueSuggestion {
        try await self.contract.repos.issues.suggestions.approve(owner: self.owner, repo: self.repo, issueNumber: self.issueNumber, suggestionId: self.suggestionId)
    }

    public func dismiss() async throws(GitHub.Failure) -> GitHub.IssueSuggestion {
        try await self.contract.repos.issues.suggestions.dismiss(owner: self.owner, repo: self.repo, issueNumber: self.issueNumber, suggestionId: self.suggestionId)
    }
}
