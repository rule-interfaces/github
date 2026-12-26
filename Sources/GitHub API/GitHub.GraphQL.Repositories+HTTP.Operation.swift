public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
import JSON

extension GitHub.GraphQL.Repositories: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "graphql"
        GitHub.GraphQL.Query<GitHub.GraphQL.Owner.Repositories>()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<GitHub.GraphQL.Owner.Repositories.Page.Coder>, GitHub.GraphQL.Refusal> {
        .init(HTTP.Reply.JSON(GitHub.GraphQL.Owner.Repositories.Page.coder), or: GitHub.GraphQL.Refusal())
    }
}
