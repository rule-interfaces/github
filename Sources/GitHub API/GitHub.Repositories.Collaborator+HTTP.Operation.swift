public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110

extension GitHub.Repositories.Collaborator: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        GitHub.Repository.Slug.Part()
        "collaborators"
        GitHub.User.Part()
    }

    public static var reply: GitHub.Repository.Collaborator.Membership { .init() }
}
