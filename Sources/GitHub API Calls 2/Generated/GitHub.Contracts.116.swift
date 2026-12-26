public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Agents {
    public struct OrganizationSecrets: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Agents {
    public var organizationSecrets: GitHub.Path.Repos.Item.Agents.OrganizationSecrets { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Agents.OrganizationSecrets {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Agents.OrganizationSecrets.Reply.List {
        try await self.contract.repos.agents.organizationSecrets.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Agents.OrganizationSecrets.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Agents.OrganizationSecrets.Reply.ListHeaders, GitHubContracts4.Repos.Agents.OrganizationSecrets.Reply.List> {
        try await self.contract.repos.agents.organizationSecrets.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Agents.OrganizationSecrets.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
