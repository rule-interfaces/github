public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Actions.Runner.Labels {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let runnerId: Int64
        package let name: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Runner.Labels {
    public func callAsFunction(_ name: Swift.String) -> GitHub.Path.Orgs.Item.Actions.Runner.Labels.Item { .init(contract: contract, org: org, runnerId: runnerId, name: name) }
}

extension GitHub.Path.Orgs.Item.Actions.Runner.Labels.Item {
    public func delete() async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Runners.Labels.Reply.DeleteOrgRunnerIdName {
        try await self.contract.orgs.actions.runners.labels.delete(org: self.org, runnerId: self.runnerId, name: self.name)
    }
}
