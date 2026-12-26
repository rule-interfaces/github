public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts4.Repos.Actions.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Approvals: Approvals.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String, runId: Int64) async throws(GitHub.Failure) -> [GitHub.EnvironmentApprovals]
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runs.Approvals: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Runs.Approvals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/runs"
        \.runId
        "approvals"
    }
}
