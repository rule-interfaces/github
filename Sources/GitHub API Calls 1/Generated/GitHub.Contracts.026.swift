public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types

extension GitHub.Path.Agents {
    public struct Task: Sendable {
        package let contract: GitHubContracts.API
        package let taskId: Swift.String
    }
}

extension GitHub.Path.Agents {
    public func task(_ taskId: Swift.String) -> GitHub.Path.Agents.Task { .init(contract: contract, taskId: taskId) }
}

extension GitHub.Path.Agents.Task {
    public func get() async throws(GitHub.Failure) -> GitHubContracts8.Agents.Tasks.Reply.GetTaskId { try await self.contract.agents.tasks.get(taskId: self.taskId) }
}
