public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
import JSON

extension GitHub.API.Repositories.Report: HTTP.Acknowledged {
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        GitHub.API.Repository.Slug.Part()
        "private-vulnerability-reporting"
    }
}
