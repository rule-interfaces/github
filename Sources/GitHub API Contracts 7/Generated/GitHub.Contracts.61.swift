public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts7.Repos.Traffic.Popular {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Referrers: Referrers.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> [GitHub.ReferrerTraffic]
        }
    }
}

extension GitHubContracts7.Repos.Traffic.Popular.Referrers: HTTP.Interface {}

extension GitHubContracts7.Repos.Traffic.Popular.Referrers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "traffic/popular/referrers"
    }
}
