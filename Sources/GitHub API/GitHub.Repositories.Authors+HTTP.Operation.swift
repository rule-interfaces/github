public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
import JSON

extension GitHub.Repositories.Authors: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "graphql"
        GitHub.Query<GitHub.Commit.Authors>()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<GitHub.Commit.Authors.Answer.Coder>, GitHub.Project.Refusal> {
        .init(HTTP.Reply.JSON(GitHub.Commit.Authors.Answer.coder), or: GitHub.Project.Refusal())
    }
}
