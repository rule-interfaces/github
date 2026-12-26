public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts6.Repos.Issues.Comments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pin: Pin.Interface, Sendable {
        public protocol Interface {
            func replace(owner: Swift.String, repo: Swift.String, commentId: Int64) async throws(GitHub.Failure) -> GitHub.IssueComment
            func delete(owner: Swift.String, repo: Swift.String, commentId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Pin: HTTP.Interface {}

extension GitHubContracts6.Repos.Issues.Comments.Pin.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "issues/comments"
        \.commentId
        "pin"
    }
}

extension GitHubContracts6.Repos.Issues.Comments.Pin.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "issues/comments"
        \.commentId
        "pin"
    }
}
