public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
import JSON

extension GitHub.API.Workflows.Dispatch: HTTP.Acknowledged {
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        GitHub.API.Repository.Slug.Part()
        "actions/workflows"
        GitHub.API.Workflow.Identifier.Part()
        "dispatches"
        HTTP.Body.json(GitHub.API.Workflow.Trigger.self)
    }
}
