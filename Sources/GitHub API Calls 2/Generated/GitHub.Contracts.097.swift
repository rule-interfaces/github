public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Actions.Run {
    public struct Approvals: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let runId: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions.Run {
    public var approvals: GitHub.Path.Repos.Item.Actions.Run.Approvals { .init(contract: contract, owner: owner, repo: repo, runId: runId) }
}

extension GitHub.Path.Repos.Item.Actions.Run.Approvals {
    public func list() async throws(GitHub.Failure) -> [GitHub.EnvironmentApprovals] {
        try await self.contract.repos.actions.runs.approvals.list(owner: self.owner, repo: self.repo, runId: self.runId)
    }
}
