public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Actions {
    public struct Runner: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let runnerId: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions {
    public func runner(_ runnerId: Int64) -> GitHub.Path.Repos.Item.Actions.Runner { .init(contract: contract, owner: owner, repo: repo, runnerId: runnerId) }
}

extension GitHub.Path.Repos.Item.Actions.Runner {
    public func get() async throws(GitHub.Failure) -> GitHub.Runner { try await self.contract.repos.actions.runners.get(owner: self.owner, repo: self.repo, runnerId: self.runnerId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.actions.runners.delete(owner: self.owner, repo: self.repo, runnerId: self.runnerId) }
}
