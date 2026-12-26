public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Issue {
    public struct Suggestions: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue {
    public var suggestions: GitHub.Path.Repos.Item.Issue.Suggestions { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber) }
}

extension GitHub.Path.Repos.Item.Issue.Suggestions {
    public func list(
        state: GitHubContracts6.Repos.Issues.Suggestions.Request.ListQuery.State? = nil,
        action: GitHubContracts6.Repos.Issues.Suggestions.Request.ListQuery.Action? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.IssueSuggestion] {
        try await self.contract.repos.issues.suggestions.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Suggestions.Request.ListQuery(state: state, action: action, perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        state: GitHubContracts6.Repos.Issues.Suggestions.Request.ListQuery.State? = nil,
        action: GitHubContracts6.Repos.Issues.Suggestions.Request.ListQuery.Action? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Suggestions.Reply.ListHeaders, [GitHub.IssueSuggestion]> {
        try await self.contract.repos.issues.suggestions.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Suggestions.Request.ListQuery(state: state, action: action, perPage: perPage, page: page)
        )
    }
}
