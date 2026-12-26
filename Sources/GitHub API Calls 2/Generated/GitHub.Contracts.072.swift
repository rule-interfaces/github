public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Actions.Runners {
    public struct Downloads: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions.Runners {
    public var downloads: GitHub.Path.Repos.Item.Actions.Runners.Downloads { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.Runners.Downloads {
    public func list() async throws(GitHub.Failure) -> [GitHub.RunnerApplication] { try await self.contract.repos.actions.runners.downloads.list(owner: self.owner, repo: self.repo) }
}
