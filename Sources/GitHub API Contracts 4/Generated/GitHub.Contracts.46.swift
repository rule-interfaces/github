public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension GitHubContracts4.Repos.Actions.Workflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disable: Disable.Interface, Sendable {
        public protocol Interface {
            func replace(owner: Swift.String, repo: Swift.String, workflowId: GitHub.WorkflowIdForm) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Actions.Workflows.Disable: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Workflows.Disable.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "actions/workflows"
        HTTP.Segment.form(GitHub.WorkflowIdForm.self)
        "disable"
    }
}
