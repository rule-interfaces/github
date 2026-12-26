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
    public struct IssueFieldValues: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue {
    public var issueFieldValues: GitHub.Path.Repos.Item.Issue.IssueFieldValues { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber) }
}

extension GitHub.Path.Repos.Item.Issue.IssueFieldValues {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.IssueFieldValue] {
        try await self.contract.repos.issues.issueFieldValues.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.IssueFieldValues.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func create(issueFieldValues: [GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Create.IssueFieldValues]? = nil) async throws(GitHub.Failure) -> [GitHub.IssueFieldValue] {
        try await self.contract.repos.issues.issueFieldValues.create(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Create(issueFieldValues: issueFieldValues)
        )
    }

    public func replace(issueFieldValues: [GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Replace.IssueFieldValues]? = nil) async throws(GitHub.Failure) -> [GitHub.IssueFieldValue] {
        try await self.contract.repos.issues.issueFieldValues.replace(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.IssueFieldValues.Request.Replace(issueFieldValues: issueFieldValues)
        )
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.IssueFieldValues.Reply.ListHeaders, [GitHub.IssueFieldValue]> {
        try await self.contract.repos.issues.issueFieldValues.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.IssueFieldValues.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
