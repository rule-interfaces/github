public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts7.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PlanningStatuses: PlanningStatuses.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> [GitHub.PlanningStatus]
        }
    }
}

extension GitHubContracts7.Repos.PlanningStatuses: HTTP.Interface {}

extension GitHubContracts7.Repos.PlanningStatuses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "planning-statuses"
    }
}
