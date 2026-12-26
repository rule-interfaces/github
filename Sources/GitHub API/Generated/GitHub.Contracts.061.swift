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
    public struct Labels: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue {
    public var labels: GitHub.Path.Repos.Item.Issue.Labels { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber) }
}

extension GitHub.Path.Repos.Item.Issue.Labels {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Label] {
        try await self.contract.repos.issues.labels.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Labels.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func create(_ request: GitHubContracts6.Repos.Issues.Labels.Request.CreateBody) async throws(GitHub.Failure) -> [GitHub.Label] {
        try await self.contract.repos.issues.labels.create(owner: self.owner, repo: self.repo, issueNumber: self.issueNumber, request)
    }

    public func replace(_ request: GitHubContracts6.Repos.Issues.Labels.Request.ReplaceBody) async throws(GitHub.Failure) -> [GitHub.Label] {
        try await self.contract.repos.issues.labels.replace(owner: self.owner, repo: self.repo, issueNumber: self.issueNumber, request)
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.issues.labels.delete(owner: self.owner, repo: self.repo, issueNumber: self.issueNumber) }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Labels.Reply.ListHeaders, [GitHub.Label]> {
        try await self.contract.repos.issues.labels.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Labels.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
