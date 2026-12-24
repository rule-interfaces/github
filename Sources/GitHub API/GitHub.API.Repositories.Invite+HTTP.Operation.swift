public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
import JSON

extension GitHub.API.Repositories.Invite: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        GitHub.API.Repository.Slug.Part()
        "collaborators"
        GitHub.API.User.Part()
        HTTP.Body.json(GitHub.API.Repository.Collaborator.Grant.self)
    }

    public static var reply: GitHub.API.Repository.Collaborator.Addition { .init() }
}
