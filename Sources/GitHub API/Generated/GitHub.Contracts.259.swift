public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path {
    public struct Classroom: Sendable {
        package let contract: GitHubContracts.API
        package let classroomId: Int64
    }
}

extension GitHub.Path {
    public func classroom(_ classroomId: Int64) -> GitHub.Path.Classroom { .init(contract: contract, classroomId: classroomId) }
}

extension GitHub.Path.Classroom {
    public func get() async throws(GitHub.Failure) { try await self.contract.classrooms.get(classroomId: self.classroomId) }
}
