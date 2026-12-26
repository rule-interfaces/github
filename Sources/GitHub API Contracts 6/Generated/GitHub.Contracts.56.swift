public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts6.Repos.Pages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Health: Health.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts6.Repos.Pages.Health.Reply.GetReply>
        }
    }
}

extension GitHubContracts6.Repos.Pages.Health: HTTP.Interface {}

extension GitHubContracts6.Repos.Pages.Health.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "pages/health"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<GitHubContracts6.Repos.Pages.Health.Reply.GetReply>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), GitHubContracts6.Repos.Pages.Health.Reply.GetReply.coder), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Pages.Health {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Pages.Health.Reply {
    public enum GetReply: Hashable, Sendable {
        case ok(GitHub.PagesHealthCheck)
        case accepted
    }
}

extension GitHubContracts6.Repos.Pages.Health.Reply.GetReply {
    static var coder: HTTP.Reply.Cases<GitHubContracts6.Repos.Pages.Health.Reply.GetReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(GitHub.PagesHealthCheck.coder).parse(&reply))
                case 202: .accepted
                default: throw .malformed
                }
            },
            writing: { (value: GitHubContracts6.Repos.Pages.Health.Reply.GetReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(GitHub.PagesHealthCheck.coder).serialize(value, into: &reply)
                case (.accepted, 202): break
                default: throw .unprintable
                }
            }
        )
    }
}
