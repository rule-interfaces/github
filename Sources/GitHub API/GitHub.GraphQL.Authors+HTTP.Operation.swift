public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
import JSON

extension GitHub.GraphQL.Authors: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "graphql"
        GitHub.GraphQL.Query<GitHub.GraphQL.Commit.Authors>()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<GitHub.GraphQL.Commit.Authors.Answer.Coder>, GitHub.GraphQL.Refusal> {
        .init(HTTP.Reply.JSON(GitHub.GraphQL.Commit.Authors.Answer.coder), or: GitHub.GraphQL.Refusal())
    }
}
