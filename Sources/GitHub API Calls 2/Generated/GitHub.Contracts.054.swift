public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Actions {
    public struct Caches: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions {
    public var caches: GitHub.Path.Repos.Item.Actions.Caches { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.Caches {
    public func list(
        perPage: Int64? = nil,
        page: Int64? = nil,
        ref: Swift.String? = nil,
        key: Swift.String? = nil,
        sort: GitHubContracts4.Repos.Actions.Caches.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts4.Repos.Actions.Caches.Request.ListQuery.Direction? = nil
    ) async throws(GitHub.Failure) -> GitHub.ActionsCacheList {
        try await self.contract.repos.actions.caches.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Actions.Caches.Request.ListQuery(perPage: perPage, page: page, ref: ref, key: key, sort: sort, direction: direction)
        ).body
    }

    public func delete(key: Swift.String, ref: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.ActionsCacheList {
        try await self.contract.repos.actions.caches.delete(owner: self.owner, repo: self.repo, GitHubContracts4.Repos.Actions.Caches.Request.DeleteOwnerRepoQuery(key: key, ref: ref))
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil,
        ref: Swift.String? = nil,
        key: Swift.String? = nil,
        sort: GitHubContracts4.Repos.Actions.Caches.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts4.Repos.Actions.Caches.Request.ListQuery.Direction? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.Caches.Reply.ListHeaders, GitHub.ActionsCacheList> {
        try await self.contract.repos.actions.caches.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Actions.Caches.Request.ListQuery(perPage: perPage, page: page, ref: ref, key: key, sort: sort, direction: direction)
        )
    }
}
