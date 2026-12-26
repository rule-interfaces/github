public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Issue.Dependencies {
    public struct Blocking: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue.Dependencies {
    public var blocking: GitHub.Path.Repos.Item.Issue.Dependencies.Blocking { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber) }
}

extension GitHub.Path.Repos.Item.Issue.Dependencies.Blocking {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Issue] {
        try await self.contract.repos.issues.dependencies.blocking.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Dependencies.Blocking.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Dependencies.Blocking.Reply.ListHeaders, [GitHub.Issue]> {
        try await self.contract.repos.issues.dependencies.blocking.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Dependencies.Blocking.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
