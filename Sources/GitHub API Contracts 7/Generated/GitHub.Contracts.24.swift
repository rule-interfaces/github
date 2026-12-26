public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts7.Repos.Releases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String, tag: Swift.String) async throws(GitHub.Failure) -> GitHub.Release
        }
    }
}

extension GitHubContracts7.Repos.Releases.Tags: HTTP.Interface {}

extension GitHubContracts7.Repos.Releases.Tags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "releases/tags"
        HTTP.Segments.Reserved<Swift.String>()
    }
}
