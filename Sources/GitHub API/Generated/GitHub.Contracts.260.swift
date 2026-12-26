public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Classroom {
    public struct Assignments: Sendable {
        package let contract: GitHubContracts.API
        package let classroomId: Int64
    }
}

extension GitHub.Path.Classroom {
    public var assignments: GitHub.Path.Classroom.Assignments { .init(contract: contract, classroomId: classroomId) }
}

extension GitHub.Path.Classroom.Assignments {
    public func get() async throws(GitHub.Failure) { try await self.contract.classrooms.assignments.get(classroomId: self.classroomId) }
}
