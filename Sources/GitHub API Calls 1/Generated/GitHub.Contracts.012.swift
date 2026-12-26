public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types

extension GitHub.Path.Agents.Repo.Automations {
    public struct AvailableTriggers: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Agents.Repo.Automations {
    public var availableTriggers: GitHub.Path.Agents.Repo.Automations.AvailableTriggers { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Agents.Repo.Automations.AvailableTriggers {
    public func list() async throws(GitHub.Failure) -> [GitHubContracts8.Agents.Repos.Automations.AvailableTriggers.Reply.List] {
        try await self.contract.agents.repos.automations.availableTriggers.list(owner: self.owner, repo: self.repo)
    }
}
