public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Agents.Repo.Automation {
    public struct Tasks: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let automationId: Swift.String
    }
}

extension GitHub.Path.Agents.Repo.Automation {
    public var tasks: GitHub.Path.Agents.Repo.Automation.Tasks { .init(contract: contract, owner: owner, repo: repo, automationId: automationId) }
}

extension GitHub.Path.Agents.Repo.Automation.Tasks {
    public func get(
        perPage: Int64? = nil,
        page: Int64? = nil,
        sort: GitHubContracts8.Agents.Repos.Automations.Tasks.Request.GetQuery.Sort? = nil,
        direction: GitHubContracts8.Agents.Repos.Automations.Tasks.Request.GetQuery.Direction? = nil,
        state: Swift.String? = nil,
        isArchived: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get {
        try await self.contract.agents.repos.automations.tasks.get(
            owner: self.owner,
            repo: self.repo,
            automationId: self.automationId,
            GitHubContracts8.Agents.Repos.Automations.Tasks.Request.GetQuery(perPage: perPage, page: page, sort: sort, direction: direction, state: state, isArchived: isArchived)
        ).body
    }

    public func create(context: Swift.String? = nil) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Create {
        try await self.contract.agents.repos.automations.tasks.create(
            owner: self.owner,
            repo: self.repo,
            automationId: self.automationId,
            GitHubContracts8.Agents.Repos.Automations.Tasks.Request.Create(context: context)
        )
    }

    public func getReply(
        perPage: Int64? = nil,
        page: Int64? = nil,
        sort: GitHubContracts8.Agents.Repos.Automations.Tasks.Request.GetQuery.Sort? = nil,
        direction: GitHubContracts8.Agents.Repos.Automations.Tasks.Request.GetQuery.Direction? = nil,
        state: Swift.String? = nil,
        isArchived: Bool? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.GetHeaders, GitHubContracts8.Agents.Repos.Automations.Tasks.Reply.Get> {
        try await self.contract.agents.repos.automations.tasks.get(
            owner: self.owner,
            repo: self.repo,
            automationId: self.automationId,
            GitHubContracts8.Agents.Repos.Automations.Tasks.Request.GetQuery(perPage: perPage, page: page, sort: sort, direction: direction, state: state, isArchived: isArchived)
        )
    }
}
