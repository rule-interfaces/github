public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Actions.RunnerGroup {
    public struct Repositories: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let runnerGroupId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Actions.RunnerGroup {
    public var repositories: GitHub.Path.Orgs.Item.Actions.RunnerGroup.Repositories { .init(contract: contract, org: org, runnerGroupId: runnerGroupId) }
}

extension GitHub.Path.Orgs.Item.Actions.RunnerGroup.Repositories {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.Reply.List {
        try await self.contract.orgs.actions.runnerGroups.repositories.list(
            org: self.org,
            runnerGroupId: self.runnerGroupId,
            GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func replace(selectedRepositoryIds: [Int64]) async throws(GitHub.Failure) {
        try await self.contract.orgs.actions.runnerGroups.repositories.replace(
            org: self.org,
            runnerGroupId: self.runnerGroupId,
            GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.Request.ReplaceOrgRunnerGroupIdRequest(selectedRepositoryIds: selectedRepositoryIds)
        )
    }
}
