public import Coder
public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path.Agents {
    public struct Tasks: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.Agents {
    public var tasks: GitHub.Path.Agents.Tasks { .init(contract: contract) }
}

extension GitHub.Path.Agents.Tasks {
    public func get(
        perPage: Int64? = nil,
        page: Int64? = nil,
        sort: GitHubContracts8.Agents.Tasks.Request.GetQuery.Sort? = nil,
        direction: GitHubContracts8.Agents.Tasks.Request.GetQuery.Direction? = nil,
        state: Swift.String? = nil,
        isArchived: Bool? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Tasks.Reply.GetQuery {
        try await self.contract.agents.tasks.get(
            GitHubContracts8.Agents.Tasks.Request.GetQuery(perPage: perPage, page: page, sort: sort, direction: direction, state: state, isArchived: isArchived, since: since)
        ).body
    }

    public func getReply(
        perPage: Int64? = nil,
        page: Int64? = nil,
        sort: GitHubContracts8.Agents.Tasks.Request.GetQuery.Sort? = nil,
        direction: GitHubContracts8.Agents.Tasks.Request.GetQuery.Direction? = nil,
        state: Swift.String? = nil,
        isArchived: Bool? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.Agents.Tasks.Reply.GetQueryHeaders, GitHubContracts8.Agents.Tasks.Reply.GetQuery> {
        try await self.contract.agents.tasks.get(
            GitHubContracts8.Agents.Tasks.Request.GetQuery(perPage: perPage, page: page, sort: sort, direction: direction, state: state, isArchived: isArchived, since: since)
        )
    }
}
