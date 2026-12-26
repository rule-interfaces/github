public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts4.Repos.Actions.Workflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timing: Timing.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String, workflowId: GitHub.WorkflowIdForm) async throws(GitHub.Failure) -> GitHub.WorkflowUsage
        }
    }
}

extension GitHubContracts4.Repos.Actions.Workflows.Timing: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Workflows.Timing.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/workflows"
        HTTP.Segment.form(GitHub.WorkflowIdForm.self)
        "timing"
    }
}
