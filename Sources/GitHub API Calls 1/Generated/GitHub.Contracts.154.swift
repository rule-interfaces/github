public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Agents {
    public struct Variables: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Agents {
    public var variables: GitHub.Path.Orgs.Item.Agents.Variables { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Agents.Variables {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Agents.Variables.Reply.List {
        try await self.contract.orgs.agents.variables.list(org: self.org, GitHubContracts1.Orgs.Agents.Variables.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func create(
        name: Swift.String,
        value: Swift.String,
        visibility: GitHubContracts1.Orgs.Agents.Variables.Request.Create.Visibility,
        selectedRepositoryIds: [Int64]? = nil
    ) async throws(GitHub.Failure) {
        try await self.contract.orgs.agents.variables.create(
            org: self.org,
            GitHubContracts1.Orgs.Agents.Variables.Request.Create(name: name, value: value, visibility: visibility, selectedRepositoryIds: selectedRepositoryIds)
        )
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts1.Orgs.Agents.Variables.Reply.ListHeaders, GitHubContracts1.Orgs.Agents.Variables.Reply.List> {
        try await self.contract.orgs.agents.variables.list(org: self.org, GitHubContracts1.Orgs.Agents.Variables.Request.ListQuery(perPage: perPage, page: page))
    }
}
