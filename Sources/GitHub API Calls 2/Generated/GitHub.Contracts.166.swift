public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Collaborators: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var collaborators: GitHub.Path.Repos.Item.Collaborators { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Collaborators {
    public func list(
        affiliation: GitHubContracts5.Repos.Collaborators.Request.ListQuery.Affiliation? = nil,
        permission: GitHubContracts5.Repos.Collaborators.Request.ListQuery.Permission? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Collaborator] {
        try await self.contract.repos.collaborators.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.Collaborators.Request.ListQuery(affiliation: affiliation, permission: permission, perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        affiliation: GitHubContracts5.Repos.Collaborators.Request.ListQuery.Affiliation? = nil,
        permission: GitHubContracts5.Repos.Collaborators.Request.ListQuery.Permission? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Collaborators.Reply.ListHeaders, [GitHub.Collaborator]> {
        try await self.contract.repos.collaborators.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.Collaborators.Request.ListQuery(affiliation: affiliation, permission: permission, perPage: perPage, page: page)
        )
    }
}
