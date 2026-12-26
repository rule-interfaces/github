public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Pull {
    public struct Commits: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let pullNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Pull {
    public var commits: GitHub.Path.Repos.Item.Pull.Commits { .init(contract: contract, owner: owner, repo: repo, pullNumber: pullNumber) }
}

extension GitHub.Path.Repos.Item.Pull.Commits {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Commit] {
        try await self.contract.repos.pulls.commits.list(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts7.Repos.Pulls.Commits.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Pulls.Commits.Reply.ListHeaders, [GitHub.Commit]> {
        try await self.contract.repos.pulls.commits.list(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts7.Repos.Pulls.Commits.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
