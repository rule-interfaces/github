public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Issue {
    public struct Reactions: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue {
    public var reactions: GitHub.Path.Repos.Item.Issue.Reactions { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber) }
}

extension GitHub.Path.Repos.Item.Issue.Reactions {
    public func list(content: GitHubContracts6.Repos.Issues.Reactions.Request.ListQuery.Content? = nil, perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Reaction] {
        try await self.contract.repos.issues.reactions.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Reactions.Request.ListQuery(content: content, perPage: perPage, page: page)
        ).body
    }

    public func create(content: GitHubContracts6.Repos.Issues.Reactions.Request.Create.Content) async throws(GitHub.Failure) -> GitHub.Reaction {
        try await self.contract.repos.issues.reactions.create(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Reactions.Request.Create(content: content)
        ).body
    }

    public func listReply(
        content: GitHubContracts6.Repos.Issues.Reactions.Request.ListQuery.Content? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Reactions.Reply.ListHeaders, [GitHub.Reaction]> {
        try await self.contract.repos.issues.reactions.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Reactions.Request.ListQuery(content: content, perPage: perPage, page: page)
        )
    }

    public func createReply(content: GitHubContracts6.Repos.Issues.Reactions.Request.Create.Content) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.Reaction> {
        try await self.contract.repos.issues.reactions.create(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Reactions.Request.Create(content: content)
        )
    }
}
