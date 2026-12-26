public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Commit {
    public struct Pulls: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let commitSha: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Commit {
    public var pulls: GitHub.Path.Repos.Item.Commit.Pulls { .init(contract: contract, owner: owner, repo: repo, commitSha: commitSha) }
}

extension GitHub.Path.Repos.Item.Commit.Pulls {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.PullRequestSimple] {
        try await self.contract.repos.commits.pulls.list(
            owner: self.owner,
            repo: self.repo,
            commitSha: self.commitSha,
            GitHubContracts5.Repos.Commits.Pulls.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Commits.Pulls.Reply.ListHeaders, [GitHub.PullRequestSimple]> {
        try await self.contract.repos.commits.pulls.list(
            owner: self.owner,
            repo: self.repo,
            commitSha: self.commitSha,
            GitHubContracts5.Repos.Commits.Pulls.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
