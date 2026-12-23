public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
import JSON

extension GitHub.Repositories.Invite: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        GitHub.Repository.Slug.Part()
        "collaborators"
        GitHub.User.Part()
        HTTP.Body.json(GitHub.Repository.Collaborator.Grant.self)
    }

    public static var reply: GitHub.Repository.Collaborator.Addition { .init() }
}
