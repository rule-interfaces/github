public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types

extension GitHub.Path.Agents.Repo.Automation {
    public struct Tag: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let automationId: Swift.String
        package let tagId: Swift.String
    }
}

extension GitHub.Path.Agents.Repo.Automation {
    public func tag(_ tagId: Swift.String) -> GitHub.Path.Agents.Repo.Automation.Tag { .init(contract: contract, owner: owner, repo: repo, automationId: automationId, tagId: tagId) }
}

extension GitHub.Path.Agents.Repo.Automation.Tag {
    public func replace(expectedTagMembershipVersion: Swift.String) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.Tags.Reply.Replace {
        try await self.contract.agents.repos.automations.tags.replace(
            owner: self.owner,
            repo: self.repo,
            automationId: self.automationId,
            tagId: self.tagId,
            GitHubContracts8.Agents.Repos.Automations.Tags.Request.Replace(expectedTagMembershipVersion: expectedTagMembershipVersion)
        )
    }

    public func delete(expectedTagMembershipVersion: Swift.String) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.Tags.Reply.Delete {
        try await self.contract.agents.repos.automations.tags.delete(
            owner: self.owner,
            repo: self.repo,
            automationId: self.automationId,
            tagId: self.tagId,
            GitHubContracts8.Agents.Repos.Automations.Tags.Request.DeleteQuery(expectedTagMembershipVersion: expectedTagMembershipVersion)
        )
    }
}
