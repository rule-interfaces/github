public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types

extension GitHub.Path.Repos.Item.Actions.Runner {
    public struct Labels: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let runnerId: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions.Runner {
    public var labels: GitHub.Path.Repos.Item.Actions.Runner.Labels { .init(contract: contract, owner: owner, repo: repo, runnerId: runnerId) }
}

extension GitHub.Path.Repos.Item.Actions.Runner.Labels {
    public func list() async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Runners.Labels.Reply.List {
        try await self.contract.repos.actions.runners.labels.list(owner: self.owner, repo: self.repo, runnerId: self.runnerId)
    }

    public func create(labels: [Swift.String]) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Runners.Labels.Reply.Create {
        try await self.contract.repos.actions.runners.labels.create(
            owner: self.owner,
            repo: self.repo,
            runnerId: self.runnerId,
            GitHubContracts4.Repos.Actions.Runners.Labels.Request.Create(labels: labels)
        )
    }

    public func replace(labels: [Swift.String]) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Runners.Labels.Reply.Replace {
        try await self.contract.repos.actions.runners.labels.replace(
            owner: self.owner,
            repo: self.repo,
            runnerId: self.runnerId,
            GitHubContracts4.Repos.Actions.Runners.Labels.Request.Replace(labels: labels)
        )
    }

    public func delete() async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Runners.Labels.Reply.DeleteOwnerRepoRunnerId {
        try await self.contract.repos.actions.runners.labels.delete(owner: self.owner, repo: self.repo, runnerId: self.runnerId)
    }
}
