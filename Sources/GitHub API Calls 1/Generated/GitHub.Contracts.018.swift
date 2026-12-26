public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Agents.Repo.Automation {
    public struct Revisions: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let automationId: Swift.String
    }
}

extension GitHub.Path.Agents.Repo.Automation {
    public var revisions: GitHub.Path.Agents.Repo.Automation.Revisions { .init(contract: contract, owner: owner, repo: repo, automationId: automationId) }
}

extension GitHub.Path.Agents.Repo.Automation.Revisions {
    public func get(cursor: Swift.String? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery {
        try await self.contract.agents.repos.automations.revisions.get(
            owner: self.owner,
            repo: self.repo,
            automationId: self.automationId,
            GitHubContracts8.Agents.Repos.Automations.Revisions.Request.GetOwnerRepoAutomationIdQuery(cursor: cursor, perPage: perPage)
        ).body
    }

    public func getReply(
        cursor: Swift.String? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure)
        -> HTTP.Reply.Message<
            GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQueryHeaders,
            GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdQuery
        >
    {
        try await self.contract.agents.repos.automations.revisions.get(
            owner: self.owner,
            repo: self.repo,
            automationId: self.automationId,
            GitHubContracts8.Agents.Repos.Automations.Revisions.Request.GetOwnerRepoAutomationIdQuery(cursor: cursor, perPage: perPage)
        )
    }
}
