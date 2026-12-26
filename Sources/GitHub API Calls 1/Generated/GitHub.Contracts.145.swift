public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.Actions {
    public struct Runner: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let runnerId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Actions {
    public func runner(_ runnerId: Int64) -> GitHub.Path.Orgs.Item.Actions.Runner { .init(contract: contract, org: org, runnerId: runnerId) }
}

extension GitHub.Path.Orgs.Item.Actions.Runner {
    public func get() async throws(GitHub.Failure) -> GitHub.Runner { try await self.contract.orgs.actions.runners.get(org: self.org, runnerId: self.runnerId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.actions.runners.delete(org: self.org, runnerId: self.runnerId) }
}
