public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
import JSON

extension GitHub.API.Repositories.Update: HTTP.Acknowledged {
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        GitHub.API.Repository.Slug.Part()
        HTTP.Segment.End()
        HTTP.Body.json(GitHub.API.Repository.Change.self)
    }
}
