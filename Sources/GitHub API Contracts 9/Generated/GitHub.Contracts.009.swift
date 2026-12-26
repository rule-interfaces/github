public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension GitHubContracts9.Classrooms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assignments: Assignments.Interface, Sendable {
        public protocol Interface {
            func get(classroomId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Classrooms.Assignments: HTTP.Interface {}

extension GitHubContracts9.Classrooms.Assignments.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "classrooms"
        \.classroomId
        "assignments"
    }
}
