public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import HTTP_Router_Reply
import IETF_RFC_9110
import JSON

extension GitHub.API.Installations.Mint: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "app/installations"
        GitHub.API.Installation.Part()
        "access_tokens"
        HTTP.Body.json(GitHub.API.Installation.Permissions.self)
    }
}
