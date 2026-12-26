public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Stats {
    public struct Participation: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Stats {
    public var participation: GitHub.Path.Repos.Item.Stats.Participation { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Stats.Participation {
    public func get() async throws(GitHub.Failure) -> GitHub.ParticipationStats { try await self.contract.repos.stats.participation.get(owner: self.owner, repo: self.repo) }
}
