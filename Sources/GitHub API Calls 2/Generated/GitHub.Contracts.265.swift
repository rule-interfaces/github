public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Pulls: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var pulls: GitHub.Path.Repos.Item.Pulls { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Pulls {
    public func list(
        state: GitHubContracts7.Repos.Pulls.Request.ListQuery.State? = nil,
        head: Swift.String? = nil,
        base: Swift.String? = nil,
        sort: GitHubContracts7.Repos.Pulls.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts7.Repos.Pulls.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.PullRequestSimple] {
        try await self.contract.repos.pulls.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.Pulls.Request.ListQuery(state: state, head: head, base: base, sort: sort, direction: direction, perPage: perPage, page: page)
        ).body
    }

    public func create(
        head: Swift.String,
        base: Swift.String,
        title: Swift.String? = nil,
        headRepo: Swift.String? = nil,
        body: Swift.String? = nil,
        maintainerCanModify: Bool? = nil,
        draft: Bool? = nil,
        issue: Int64? = nil
    ) async throws(GitHub.Failure) -> GitHub.PullRequest {
        try await self.contract.repos.pulls.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.Pulls.Request.Create(head: head, base: base, title: title, headRepo: headRepo, body: body, maintainerCanModify: maintainerCanModify, draft: draft, issue: issue)
        ).body
    }

    public func listReply(
        state: GitHubContracts7.Repos.Pulls.Request.ListQuery.State? = nil,
        head: Swift.String? = nil,
        base: Swift.String? = nil,
        sort: GitHubContracts7.Repos.Pulls.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts7.Repos.Pulls.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Pulls.Reply.ListHeaders, [GitHub.PullRequestSimple]> {
        try await self.contract.repos.pulls.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.Pulls.Request.ListQuery(state: state, head: head, base: base, sort: sort, direction: direction, perPage: perPage, page: page)
        )
    }

    public func createReply(
        head: Swift.String,
        base: Swift.String,
        title: Swift.String? = nil,
        headRepo: Swift.String? = nil,
        body: Swift.String? = nil,
        maintainerCanModify: Bool? = nil,
        draft: Bool? = nil,
        issue: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Pulls.Reply.CreateHeaders, GitHub.PullRequest> {
        try await self.contract.repos.pulls.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.Pulls.Request.Create(head: head, base: base, title: title, headRepo: headRepo, body: body, maintainerCanModify: maintainerCanModify, draft: draft, issue: issue)
        )
    }
}
