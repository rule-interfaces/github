public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts7.Repos.Stats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contributors: Contributors.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts7.Repos.Stats.Contributors.Reply.ListReply>
        }
    }
}

extension GitHubContracts7.Repos.Stats.Contributors: HTTP.Interface {}

extension GitHubContracts7.Repos.Stats.Contributors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "stats/contributors"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<GitHubContracts7.Repos.Stats.Contributors.Reply.ListReply>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), GitHubContracts7.Repos.Stats.Contributors.Reply.ListReply.coder), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts7.Repos.Stats.Contributors {
    public enum Reply {}
}

extension GitHubContracts7.Repos.Stats.Contributors.Reply {
    public enum ListReply: Hashable, Sendable {
        case ok([GitHub.ContributorActivity])
        case accepted(JSON)
        case noContent
    }
}

extension GitHubContracts7.Repos.Stats.Contributors.Reply.ListReply {
    static var coder: HTTP.Reply.Cases<GitHubContracts7.Repos.Stats.Contributors.Reply.ListReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON([GitHub.ContributorActivity].coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(JSON.coder).parse(&reply))
                case 204: .noContent
                default: throw .malformed
                }
            },
            writing: { (value: GitHubContracts7.Repos.Stats.Contributors.Reply.ListReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON([GitHub.ContributorActivity].coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(JSON.coder).serialize(value, into: &reply)
                case (.noContent, 204): break
                default: throw .unprintable
                }
            }
        )
    }
}
