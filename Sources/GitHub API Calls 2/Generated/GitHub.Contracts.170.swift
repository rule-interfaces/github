public import Coder
public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path.Repos.Item {
    public struct Commits: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var commits: GitHub.Path.Repos.Item.Commits { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Commits {
    public func list(
        sha: Swift.String? = nil,
        path: Swift.String? = nil,
        author: Swift.String? = nil,
        committer: Swift.String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Commit] {
        try await self.contract.repos.commits.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.Commits.Request.ListQuery(sha: sha, path: path, author: author, committer: committer, since: since, until: until, perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        sha: Swift.String? = nil,
        path: Swift.String? = nil,
        author: Swift.String? = nil,
        committer: Swift.String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Commits.Reply.ListHeaders, [GitHub.Commit]> {
        try await self.contract.repos.commits.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.Commits.Request.ListQuery(sha: sha, path: path, author: author, committer: committer, since: since, until: until, perPage: perPage, page: page)
        )
    }
}
