public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types

extension GitHub.Path.Agents.Repo {
    public struct Task: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let taskId: Swift.String
    }
}

extension GitHub.Path.Agents.Repo {
    public func task(_ taskId: Swift.String) -> GitHub.Path.Agents.Repo.Task { .init(contract: contract, owner: owner, repo: repo, taskId: taskId) }
}

extension GitHub.Path.Agents.Repo.Task {
    public func get() async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoTaskId {
        try await self.contract.agents.repos.tasks.get(owner: self.owner, repo: self.repo, taskId: self.taskId)
    }
}
