public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Actions {
    public struct ConcurrencyGroups: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions {
    public var concurrencyGroups: GitHub.Path.Repos.Item.Actions.ConcurrencyGroups { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.ConcurrencyGroups {
    public func list(perPage: Int64? = nil, after: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.ConcurrencyGroupList {
        try await self.contract.repos.actions.concurrencyGroups.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Actions.ConcurrencyGroups.Request.ListOwnerRepoQuery(perPage: perPage, after: after)
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        after: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.ConcurrencyGroups.Reply.ListOwnerRepoQueryHeaders, GitHub.ConcurrencyGroupList> {
        try await self.contract.repos.actions.concurrencyGroups.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Actions.ConcurrencyGroups.Request.ListOwnerRepoQuery(perPage: perPage, after: after)
        )
    }
}
