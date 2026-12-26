public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Issue {
    public struct RelatesTo: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue {
    public var relatesTo: GitHub.Path.Repos.Item.Issue.RelatesTo { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber) }
}

extension GitHub.Path.Repos.Item.Issue.RelatesTo {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Issue] {
        try await self.contract.repos.issues.relatesTo.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.RelatesTo.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func create(issueId: Int64) async throws(GitHub.Failure) -> GitHub.Issue {
        try await self.contract.repos.issues.relatesTo.create(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.RelatesTo.Request.Create(issueId: issueId)
        ).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.RelatesTo.Reply.ListHeaders, [GitHub.Issue]> {
        try await self.contract.repos.issues.relatesTo.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.RelatesTo.Request.ListQuery(perPage: perPage, page: page)
        )
    }

    public func createReply(issueId: Int64) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.RelatesTo.Reply.CreateHeaders, GitHub.Issue> {
        try await self.contract.repos.issues.relatesTo.create(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.RelatesTo.Request.Create(issueId: issueId)
        )
    }
}
