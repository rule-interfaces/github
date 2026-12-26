public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types

extension GitHub.Path.Agents.Repo {
    public struct Automation: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let automationId: Swift.String
    }
}

extension GitHub.Path.Agents.Repo {
    public func automation(_ automationId: Swift.String) -> GitHub.Path.Agents.Repo.Automation { .init(contract: contract, owner: owner, repo: repo, automationId: automationId) }
}

extension GitHub.Path.Agents.Repo.Automation {
    public func get(isTagMembershipIncluded: Bool? = nil) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.Reply.Get {
        try await self.contract.agents.repos.automations.get(
            owner: self.owner,
            repo: self.repo,
            automationId: self.automationId,
            GitHubContracts8.Agents.Repos.Automations.Request.GetQuery(isTagMembershipIncluded: isTagMembershipIncluded)
        )
    }

    public func update(
        name: Swift.String? = nil,
        enabled: Bool? = nil,
        requireActorWritePermission: Bool? = nil,
        continuousHistory: Bool? = nil,
        model: Swift.String? = nil,
        reasoningEffort: GitHubContracts8.Agents.Repos.Automations.Request.Update.ReasoningEffort? = nil,
        triggers: GitHubContracts8.Agents.Repos.Automations.Request.Update.Triggers? = nil,
        prompt: Swift.String? = nil,
        tools: [Swift.String]? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.Reply.Update {
        try await self.contract.agents.repos.automations.update(
            owner: self.owner,
            repo: self.repo,
            automationId: self.automationId,
            GitHubContracts8.Agents.Repos.Automations.Request.Update(
                name: name,
                enabled: enabled,
                requireActorWritePermission: requireActorWritePermission,
                continuousHistory: continuousHistory,
                model: model,
                reasoningEffort: reasoningEffort,
                triggers: triggers,
                prompt: prompt,
                tools: tools
            )
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.agents.repos.automations.delete(owner: self.owner, repo: self.repo, automationId: self.automationId) }
}
