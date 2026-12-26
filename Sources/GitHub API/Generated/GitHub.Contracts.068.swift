public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Issue {
    public struct SubIssues: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue {
    public var subIssues: GitHub.Path.Repos.Item.Issue.SubIssues { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber) }
}

extension GitHub.Path.Repos.Item.Issue.SubIssues {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Issue] {
        try await self.contract.repos.issues.subIssues.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.SubIssues.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func create(subIssueId: Int64, replaceParent: Bool? = nil) async throws(GitHub.Failure) -> GitHub.Issue {
        try await self.contract.repos.issues.subIssues.create(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.SubIssues.Request.Create(subIssueId: subIssueId, replaceParent: replaceParent)
        ).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.SubIssues.Reply.ListHeaders, [GitHub.Issue]> {
        try await self.contract.repos.issues.subIssues.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.SubIssues.Request.ListQuery(perPage: perPage, page: page)
        )
    }

    public func createReply(
        subIssueId: Int64,
        replaceParent: Bool? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.SubIssues.Reply.CreateHeaders, GitHub.Issue> {
        try await self.contract.repos.issues.subIssues.create(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.SubIssues.Request.Create(subIssueId: subIssueId, replaceParent: replaceParent)
        )
    }
}
