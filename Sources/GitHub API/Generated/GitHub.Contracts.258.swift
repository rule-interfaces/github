public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Assignment {
    public struct Grades: Sendable {
        package let contract: GitHubContracts.API
        package let assignmentId: Int64
    }
}

extension GitHub.Path.Assignment {
    public var grades: GitHub.Path.Assignment.Grades { .init(contract: contract, assignmentId: assignmentId) }
}

extension GitHub.Path.Assignment.Grades {
    public func get() async throws(GitHub.Failure) { try await self.contract.assignments.grades.get(assignmentId: self.assignmentId) }
}
