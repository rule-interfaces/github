public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110

extension GitHub.API.Repositories.Zipball: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        GitHub.API.Repository.Slug.Part()
        "zipball"
        GitHub.API.Commit.Part()
    }
}
