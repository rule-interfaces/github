public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assignments: Assignments.Interface, Sendable {
        public protocol Interface {
            var acceptedAssignments: GitHubContracts9.Assignments.AcceptedAssignments { get }
            var grades: GitHubContracts9.Assignments.Grades { get }
            func get(assignmentId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Assignments: HTTP.Interface {}

extension GitHubContracts9.Assignments.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "assignments"
        \.assignmentId
    }
}
