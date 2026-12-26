public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types

extension GitHub.Path.Agents.Repo.Automation {
    public struct Revision: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let automationId: Swift.String
        package let revisionId: Swift.String
    }
}

extension GitHub.Path.Agents.Repo.Automation {
    public func revision(_ revisionId: Swift.String) -> GitHub.Path.Agents.Repo.Automation.Revision {
        .init(contract: contract, owner: owner, repo: repo, automationId: automationId, revisionId: revisionId)
    }
}

extension GitHub.Path.Agents.Repo.Automation.Revision {
    public func get() async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.Revisions.Reply.GetOwnerRepoAutomationIdRevisionId {
        try await self.contract.agents.repos.automations.revisions.get(owner: self.owner, repo: self.repo, automationId: self.automationId, revisionId: self.revisionId)
    }
}
