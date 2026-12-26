public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Actions {
    public struct ConcurrencyGroup: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let concurrencyGroupName: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions {
    public func concurrencyGroup(_ concurrencyGroupName: Swift.String) -> GitHub.Path.Repos.Item.Actions.ConcurrencyGroup {
        .init(contract: contract, owner: owner, repo: repo, concurrencyGroupName: concurrencyGroupName)
    }
}

extension GitHub.Path.Repos.Item.Actions.ConcurrencyGroup {
    public func list(aheadOfRun: Int64? = nil, aheadOfJob: Int64? = nil) async throws(GitHub.Failure) -> GitHub.ConcurrencyGroup {
        try await self.contract.repos.actions.concurrencyGroups.list(
            owner: self.owner,
            repo: self.repo,
            concurrencyGroupName: self.concurrencyGroupName,
            GitHubContracts4.Repos.Actions.ConcurrencyGroups.Request.ListOwnerRepoConcurrencyGroupNameQuery(aheadOfRun: aheadOfRun, aheadOfJob: aheadOfJob)
        )
    }
}
