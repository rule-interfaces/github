public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110

extension GitHub.API.Workflows.Rerun: HTTP.Acknowledged {
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        GitHub.API.Repository.Slug.Part()
        "actions/runs"
        \.run
        "rerun-failed-jobs"
    }
}
