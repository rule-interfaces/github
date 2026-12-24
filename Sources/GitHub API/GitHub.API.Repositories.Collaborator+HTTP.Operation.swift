public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110

extension GitHub.API.Repositories.Collaborator: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        GitHub.API.Repository.Slug.Part()
        "collaborators"
        GitHub.API.User.Part()
    }

    public static var reply: GitHub.API.Repository.Collaborator.Membership { .init() }
}
