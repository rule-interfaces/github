public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Agents {
    public struct Automations: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.Agents {
    public var automations: GitHub.Path.Agents.Automations { .init(contract: contract) }
}

extension GitHub.Path.Agents.Automations {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        type: GitHubContracts8.Agents.Automations.Request.ListQuery.TypeValue? = nil
    ) async throws(GitHub.Failure) -> [GitHubContracts8.Agents.Automations.Reply.List] {
        try await self.contract.agents.automations.list(GitHubContracts8.Agents.Automations.Request.ListQuery(page: page, perPage: perPage, type: type)).body
    }

    public func listReply(
        page: Int64? = nil,
        perPage: Int64? = nil,
        type: GitHubContracts8.Agents.Automations.Request.ListQuery.TypeValue? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.Agents.Automations.Reply.ListHeaders, [GitHubContracts8.Agents.Automations.Reply.List]> {
        try await self.contract.agents.automations.list(GitHubContracts8.Agents.Automations.Request.ListQuery(page: page, perPage: perPage, type: type))
    }
}
