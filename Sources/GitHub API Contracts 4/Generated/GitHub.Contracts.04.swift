public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts4.Repos.Actions.Cache {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.ActionsCacheUsageByRepository
        }
    }
}

extension GitHubContracts4.Repos.Actions.Cache.Usage: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Cache.Usage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/cache/usage"
    }
}
