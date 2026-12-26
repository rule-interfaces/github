public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Actions.Runner {
    public struct Labels: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let runnerId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Actions.Runner {
    public var labels: GitHub.Path.Orgs.Item.Actions.Runner.Labels { .init(contract: contract, org: org, runnerId: runnerId) }
}

extension GitHub.Path.Orgs.Item.Actions.Runner.Labels {
    public func list() async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Runners.Labels.Reply.List {
        try await self.contract.orgs.actions.runners.labels.list(org: self.org, runnerId: self.runnerId)
    }

    public func create(labels: [Swift.String]) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Runners.Labels.Reply.Create {
        try await self.contract.orgs.actions.runners.labels.create(org: self.org, runnerId: self.runnerId, GitHubContracts1.Orgs.Actions.Runners.Labels.Request.Create(labels: labels))
    }

    public func replace(labels: [Swift.String]) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Runners.Labels.Reply.Replace {
        try await self.contract.orgs.actions.runners.labels.replace(org: self.org, runnerId: self.runnerId, GitHubContracts1.Orgs.Actions.Runners.Labels.Request.Replace(labels: labels))
    }

    public func delete() async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Runners.Labels.Reply.DeleteOrgRunnerId {
        try await self.contract.orgs.actions.runners.labels.delete(org: self.org, runnerId: self.runnerId)
    }
}
