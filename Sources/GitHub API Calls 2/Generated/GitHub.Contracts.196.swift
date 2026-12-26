public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Dependabot {
    public struct UpdateJob: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let updateJobId: Int64
    }
}

extension GitHub.Path.Repos.Item.Dependabot {
    public func updateJob(_ updateJobId: Int64) -> GitHub.Path.Repos.Item.Dependabot.UpdateJob { .init(contract: contract, owner: owner, repo: repo, updateJobId: updateJobId) }
}

extension GitHub.Path.Repos.Item.Dependabot.UpdateJob {
    public func get() async throws(GitHub.Failure) -> GitHub.DependabotUpdateJob {
        try await self.contract.repos.dependabot.updates.get(owner: self.owner, repo: self.repo, updateJobId: self.updateJobId)
    }
}
