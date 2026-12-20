public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110

extension GitHub.Repositories.Remove: HTTP.Acknowledged {
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        GitHub.Repository.Slug.Part()
        "collaborators"
        GitHub.User.Part()
    }
}
