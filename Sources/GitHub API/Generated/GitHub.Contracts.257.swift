public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Assignment {
    public struct AcceptedAssignments: Sendable {
        package let contract: GitHubContracts.API
        package let assignmentId: Int64
    }
}

extension GitHub.Path.Assignment {
    public var acceptedAssignments: GitHub.Path.Assignment.AcceptedAssignments { .init(contract: contract, assignmentId: assignmentId) }
}

extension GitHub.Path.Assignment.AcceptedAssignments {
    public func get() async throws(GitHub.Failure) { try await self.contract.assignments.acceptedAssignments.get(assignmentId: self.assignmentId) }
}
