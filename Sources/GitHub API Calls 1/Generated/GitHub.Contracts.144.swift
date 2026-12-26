public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Actions.RunnerGroup {
    public struct Runner: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let runnerGroupId: Int64
        package let runnerId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Actions.RunnerGroup {
    public func runner(_ runnerId: Int64) -> GitHub.Path.Orgs.Item.Actions.RunnerGroup.Runner { .init(contract: contract, org: org, runnerGroupId: runnerGroupId, runnerId: runnerId) }
}

extension GitHub.Path.Orgs.Item.Actions.RunnerGroup.Runner {
    public func replace() async throws(GitHub.Failure) { try await self.contract.orgs.actions.runnerGroups.runners.replace(org: self.org, runnerGroupId: self.runnerGroupId, runnerId: self.runnerId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.actions.runnerGroups.runners.delete(org: self.org, runnerGroupId: self.runnerGroupId, runnerId: self.runnerId) }
}
