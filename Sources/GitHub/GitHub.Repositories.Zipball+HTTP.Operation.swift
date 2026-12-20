public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110

extension GitHub.Repositories.Zipball: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        GitHub.Repository.Slug.Part()
        "zipball"
        GitHub.Commit.Part()
    }
}
