public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Commits.Item {
    public struct Statuses: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let ref: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Commits.Item {
    public var statuses: GitHub.Path.Repos.Item.Commits.Item.Statuses { .init(contract: contract, owner: owner, repo: repo, ref: ref) }
}

extension GitHub.Path.Repos.Item.Commits.Item.Statuses {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Status] {
        try await self.contract.repos.commits.statuses.list(
            owner: self.owner,
            repo: self.repo,
            ref: self.ref,
            GitHubContracts5.Repos.Commits.Statuses.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Commits.Statuses.Reply.ListHeaders, [GitHub.Status]> {
        try await self.contract.repos.commits.statuses.list(owner: self.owner, repo: self.repo, ref: self.ref, GitHubContracts5.Repos.Commits.Statuses.Request.ListQuery(perPage: perPage, page: page))
    }
}
