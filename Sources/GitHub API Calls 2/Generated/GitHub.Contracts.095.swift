public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types

extension GitHub.Path.Repos.Item.Actions.Runner.Labels {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let runnerId: Int64
        package let name: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions.Runner.Labels {
    public func callAsFunction(_ name: Swift.String) -> GitHub.Path.Repos.Item.Actions.Runner.Labels.Item { .init(contract: contract, owner: owner, repo: repo, runnerId: runnerId, name: name) }
}

extension GitHub.Path.Repos.Item.Actions.Runner.Labels.Item {
    public func delete() async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Runners.Labels.Reply.DeleteOwnerRepoRunnerIdName {
        try await self.contract.repos.actions.runners.labels.delete(owner: self.owner, repo: self.repo, runnerId: self.runnerId, name: self.name)
    }
}
