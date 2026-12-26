public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Forks: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var forks: GitHub.Path.Repos.Item.Forks { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Forks {
    public func list(sort: GitHubContracts5.Repos.Forks.Request.ListQuery.Sort? = nil, perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.MinimalRepository] {
        try await self.contract.repos.forks.list(owner: self.owner, repo: self.repo, GitHubContracts5.Repos.Forks.Request.ListQuery(sort: sort, perPage: perPage, page: page)).body
    }

    public func create(organization: Swift.String? = nil, name: Swift.String? = nil, defaultBranchOnly: Bool? = nil) async throws(GitHub.Failure) -> GitHub.FullRepository {
        try await self.contract.repos.forks.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.Forks.Request.Create(organization: organization, name: name, defaultBranchOnly: defaultBranchOnly)
        )
    }

    public func listReply(
        sort: GitHubContracts5.Repos.Forks.Request.ListQuery.Sort? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Forks.Reply.ListHeaders, [GitHub.MinimalRepository]> {
        try await self.contract.repos.forks.list(owner: self.owner, repo: self.repo, GitHubContracts5.Repos.Forks.Request.ListQuery(sort: sort, perPage: perPage, page: page))
    }
}
