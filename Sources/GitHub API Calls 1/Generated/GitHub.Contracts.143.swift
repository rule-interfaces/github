public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Actions.RunnerGroup {
    public struct Repository: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let runnerGroupId: Int64
        package let repositoryId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Actions.RunnerGroup {
    public func repository(_ repositoryId: Int64) -> GitHub.Path.Orgs.Item.Actions.RunnerGroup.Repository {
        .init(contract: contract, org: org, runnerGroupId: runnerGroupId, repositoryId: repositoryId)
    }
}

extension GitHub.Path.Orgs.Item.Actions.RunnerGroup.Repository {
    public func replace() async throws(GitHub.Failure) {
        try await self.contract.orgs.actions.runnerGroups.repositories.replace(org: self.org, runnerGroupId: self.runnerGroupId, repositoryId: self.repositoryId)
    }

    public func delete() async throws(GitHub.Failure) {
        try await self.contract.orgs.actions.runnerGroups.repositories.delete(org: self.org, runnerGroupId: self.runnerGroupId, repositoryId: self.repositoryId)
    }
}
