public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension GitHubContracts9.Assignments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AcceptedAssignments: AcceptedAssignments.Interface, Sendable {
        public protocol Interface {
            func get(assignmentId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Assignments.AcceptedAssignments: HTTP.Interface {}

extension GitHubContracts9.Assignments.AcceptedAssignments.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "assignments"
        \.assignmentId
        "accepted_assignments"
    }
}
