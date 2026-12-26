public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Actions {
    public struct Job: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let jobId: Int64
    }
}

extension GitHub.Path.Repos.Item.Actions {
    public func job(_ jobId: Int64) -> GitHub.Path.Repos.Item.Actions.Job { .init(contract: contract, owner: owner, repo: repo, jobId: jobId) }
}

extension GitHub.Path.Repos.Item.Actions.Job {
    public func get() async throws(GitHub.Failure) -> GitHub.Job { try await self.contract.repos.actions.jobs.get(owner: self.owner, repo: self.repo, jobId: self.jobId) }

    public func rerun(enableDebugLogging: Bool? = nil, enableDebugger: Bool? = nil) async throws(GitHub.Failure) {
        try await self.contract.repos.actions.jobs.rerun(
            owner: self.owner,
            repo: self.repo,
            jobId: self.jobId,
            GitHubContracts4.Repos.Actions.Jobs.Request.Rerun(enableDebugLogging: enableDebugLogging, enableDebugger: enableDebugger)
        )
    }
}
