public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Commit {
    public struct Comments: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let commitSha: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Commit {
    public var comments: GitHub.Path.Repos.Item.Commit.Comments { .init(contract: contract, owner: owner, repo: repo, commitSha: commitSha) }
}

extension GitHub.Path.Repos.Item.Commit.Comments {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.CommitComment] {
        try await self.contract.repos.commits.comments.list(
            owner: self.owner,
            repo: self.repo,
            commitSha: self.commitSha,
            GitHubContracts5.Repos.Commits.Comments.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func create(body: Swift.String, path: Swift.String? = nil, position: Int64? = nil, line: Int64? = nil) async throws(GitHub.Failure) -> GitHub.CommitComment {
        try await self.contract.repos.commits.comments.create(
            owner: self.owner,
            repo: self.repo,
            commitSha: self.commitSha,
            GitHubContracts5.Repos.Commits.Comments.Request.Create(body: body, path: path, position: position, line: line)
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Commits.Comments.Reply.ListHeaders, [GitHub.CommitComment]> {
        try await self.contract.repos.commits.comments.list(
            owner: self.owner,
            repo: self.repo,
            commitSha: self.commitSha,
            GitHubContracts5.Repos.Commits.Comments.Request.ListQuery(perPage: perPage, page: page)
        )
    }

    public func createReply(
        body: Swift.String,
        path: Swift.String? = nil,
        position: Int64? = nil,
        line: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Commits.Comments.Reply.CreateHeaders, GitHub.CommitComment> {
        try await self.contract.repos.commits.comments.create(
            owner: self.owner,
            repo: self.repo,
            commitSha: self.commitSha,
            GitHubContracts5.Repos.Commits.Comments.Request.Create(body: body, path: path, position: position, line: line)
        )
    }
}
