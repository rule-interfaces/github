public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts6.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ImmutableReleases: ImmutableReleases.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.CheckImmutableReleases
            func replace(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure)
            func delete(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts6.Repos.ImmutableReleases: HTTP.Interface {}

extension GitHubContracts6.Repos.ImmutableReleases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "immutable-releases"
    }
}

extension GitHubContracts6.Repos.ImmutableReleases.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "immutable-releases"
    }
}

extension GitHubContracts6.Repos.ImmutableReleases.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "immutable-releases"
    }
}
