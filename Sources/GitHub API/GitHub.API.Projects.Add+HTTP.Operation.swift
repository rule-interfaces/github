public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
import JSON

extension GitHub.API.Projects.Add: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "graphql"
        HTTP.Body.json(GitHub.API.Project.Addition.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<GitHub.API.Project.Item.Coder>, GitHub.API.Project.Refusal> {
        .init(HTTP.Reply.JSON(GitHub.API.Project.Item.coder), or: GitHub.API.Project.Refusal())
    }
}
