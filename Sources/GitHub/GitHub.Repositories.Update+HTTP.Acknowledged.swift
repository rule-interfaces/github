public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
import JSON

extension GitHub.Repositories.Update: HTTP.Acknowledged {
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        GitHub.Repository.Slug.Part()
        HTTP.Segment.End()
        HTTP.Body.json(GitHub.Repository.Change.self)
    }
}
