public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Branches: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var branches: GitHub.Path.Repos.Item.Branches { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Branches {
    public func list(protected: Bool? = nil, perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.ShortBranch] {
        try await self.contract.repos.branches.list(owner: self.owner, repo: self.repo, GitHubContracts4.Repos.Branches.Request.ListQuery(protected: protected, perPage: perPage, page: page)).body
    }

    public func listReply(
        protected: Bool? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Branches.Reply.ListHeaders, [GitHub.ShortBranch]> {
        try await self.contract.repos.branches.list(owner: self.owner, repo: self.repo, GitHubContracts4.Repos.Branches.Request.ListQuery(protected: protected, perPage: perPage, page: page))
    }
}
