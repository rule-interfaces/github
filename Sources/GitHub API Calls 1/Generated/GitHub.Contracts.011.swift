public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types

extension GitHub.Path.Agents.Repo.Automations {
    public struct AvailableTools: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Agents.Repo.Automations {
    public var availableTools: GitHub.Path.Agents.Repo.Automations.AvailableTools { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Agents.Repo.Automations.AvailableTools {
    public func get() async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply.Get {
        try await self.contract.agents.repos.automations.availableTools.get(owner: self.owner, repo: self.repo)
    }
}
