public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Agents {
    public struct OrganizationVariables: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Agents {
    public var organizationVariables: GitHub.Path.Repos.Item.Agents.OrganizationVariables { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Agents.OrganizationVariables {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Agents.OrganizationVariables.Reply.List {
        try await self.contract.repos.agents.organizationVariables.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Agents.OrganizationVariables.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Agents.OrganizationVariables.Reply.ListHeaders, GitHubContracts4.Repos.Agents.OrganizationVariables.Reply.List> {
        try await self.contract.repos.agents.organizationVariables.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Agents.OrganizationVariables.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
