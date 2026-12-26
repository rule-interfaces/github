public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Environment {
    public struct Variables: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let environmentName: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Environment {
    public var variables: GitHub.Path.Repos.Item.Environment.Variables { .init(contract: contract, owner: owner, repo: repo, environmentName: environmentName) }
}

extension GitHub.Path.Repos.Item.Environment.Variables {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Environments.Variables.Reply.List {
        try await self.contract.repos.environments.variables.list(
            owner: self.owner,
            repo: self.repo,
            environmentName: self.environmentName,
            GitHubContracts5.Repos.Environments.Variables.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func create(name: Swift.String, value: Swift.String) async throws(GitHub.Failure) {
        try await self.contract.repos.environments.variables.create(
            owner: self.owner,
            repo: self.repo,
            environmentName: self.environmentName,
            GitHubContracts5.Repos.Environments.Variables.Request.Create(name: name, value: value)
        )
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Environments.Variables.Reply.ListHeaders, GitHubContracts5.Repos.Environments.Variables.Reply.List> {
        try await self.contract.repos.environments.variables.list(
            owner: self.owner,
            repo: self.repo,
            environmentName: self.environmentName,
            GitHubContracts5.Repos.Environments.Variables.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
