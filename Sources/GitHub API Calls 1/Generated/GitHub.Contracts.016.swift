public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types

extension GitHub.Path.Agents.Repo {
    public struct Tag: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let tagId: Swift.String
    }
}

extension GitHub.Path.Agents.Repo {
    public func tag(_ tagId: Swift.String) -> GitHub.Path.Agents.Repo.Tag { .init(contract: contract, owner: owner, repo: repo, tagId: tagId) }
}

extension GitHub.Path.Agents.Repo.Tag {
    public func get() async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.AutomationTags.Reply.Get {
        try await self.contract.agents.repos.automationTags.get(owner: self.owner, repo: self.repo, tagId: self.tagId)
    }

    public func update(
        expectedTagVersion: Swift.String,
        name: Swift.String? = nil,
        description: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.AutomationTags.Reply.Update {
        try await self.contract.agents.repos.automationTags.update(
            owner: self.owner,
            repo: self.repo,
            tagId: self.tagId,
            GitHubContracts8.Agents.Repos.AutomationTags.Request.Update(expectedTagVersion: expectedTagVersion, name: name, description: description)
        )
    }

    public func delete(expectedTagVersion: Swift.String) async throws(GitHub.Failure) {
        try await self.contract.agents.repos.automationTags.delete(
            owner: self.owner,
            repo: self.repo,
            tagId: self.tagId,
            GitHubContracts8.Agents.Repos.AutomationTags.Request.DeleteQuery(expectedTagVersion: expectedTagVersion)
        )
    }
}
