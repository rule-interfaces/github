public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts6.Repos.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Parent: Parent.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String, issueNumber: Int64) async throws(GitHub.Failure) -> GitHub.Issue
        }
    }
}

extension GitHubContracts6.Repos.Issues.Parent: HTTP.Interface {}

extension GitHubContracts6.Repos.Issues.Parent.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/issues/comments/{}", "repos/{}/{}/issues/events/{}")
        "repos"
        \.owner
        \.repo
        "issues"
        \.issueNumber
        "parent"
    }
}
