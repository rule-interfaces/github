public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path {
    public struct Assignment: Sendable {
        package let contract: GitHubContracts.API
        package let assignmentId: Int64
    }
}

extension GitHub.Path {
    public func assignment(_ assignmentId: Int64) -> GitHub.Path.Assignment { .init(contract: contract, assignmentId: assignmentId) }
}

extension GitHub.Path.Assignment {
    public func get() async throws(GitHub.Failure) { try await self.contract.assignments.get(assignmentId: self.assignmentId) }
}
