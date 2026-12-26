public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Classrooms: Classrooms.Interface, Sendable {
        public protocol Interface {
            var assignments: GitHubContracts9.Classrooms.Assignments { get }
            func get() async throws(GitHub.Failure)
            func get(classroomId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Classrooms: HTTP.Interface {}

extension GitHubContracts9.Classrooms.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "classrooms"
    }
}

extension GitHubContracts9.Classrooms.GetClassroomId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "classrooms"
        \.classroomId
    }
}
