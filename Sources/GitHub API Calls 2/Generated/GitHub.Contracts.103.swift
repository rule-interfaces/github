public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types

extension GitHub.Path.Repos.Item.Actions.Run {
    public struct PendingDeployments: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let runId: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions.Run {
    public var pendingDeployments: GitHub.Path.Repos.Item.Actions.Run.PendingDeployments { .init(contract: contract, owner: owner, repo: repo, runId: runId) }
}

extension GitHub.Path.Repos.Item.Actions.Run.PendingDeployments {
    public func list() async throws(GitHub.Failure) -> [GitHub.PendingDeployment] {
        try await self.contract.repos.actions.runs.pendingDeployments.list(owner: self.owner, repo: self.repo, runId: self.runId)
    }

    public func create(
        environmentIds: [Int64],
        state: GitHubContracts4.Repos.Actions.Runs.PendingDeployments.Request.Create.State,
        comment: Swift.String
    ) async throws(GitHub.Failure) -> [GitHub.Deployment] {
        try await self.contract.repos.actions.runs.pendingDeployments.create(
            owner: self.owner,
            repo: self.repo,
            runId: self.runId,
            GitHubContracts4.Repos.Actions.Runs.PendingDeployments.Request.Create(environmentIds: environmentIds, state: state, comment: comment)
        )
    }
}
