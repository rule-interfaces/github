public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item {
    public struct Stacks: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var stacks: GitHub.Path.Repos.Item.Stacks { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Stacks {
    public func list(pullRequest: Int64? = nil, perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.PullRequestStackMinimal] {
        try await self.contract.repos.stacks.list(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Stacks.Request.ListQuery(pullRequest: pullRequest, perPage: perPage, page: page))
    }

    public func create(pullRequests: [Int64]) async throws(GitHub.Failure) -> GitHubContracts7.Repos.Stacks.Reply.Create {
        try await self.contract.repos.stacks.create(owner: self.owner, repo: self.repo, GitHubContracts7.Repos.Stacks.Request.Create(pullRequests: pullRequests))
    }
}
