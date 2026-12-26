public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts6.Repos.Git {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ref: Ref.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String, ref: Swift.String) async throws(GitHub.Failure) -> GitHub.GitRef
        }
    }
}

extension GitHubContracts6.Repos.Git.Ref: HTTP.Interface {}

extension GitHubContracts6.Repos.Git.Ref.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "git/ref"
        HTTP.Segments.Reserved<Swift.String>()
    }
}
