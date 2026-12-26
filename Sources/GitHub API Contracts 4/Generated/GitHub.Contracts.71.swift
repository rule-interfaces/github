public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts4.Repos.Branches.Protection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Restrictions: Restrictions.Interface, Sendable {
        public protocol Interface {
            var apps: GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps { get }
            var teams: GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams { get }
            var users: GitHubContracts4.Repos.Branches.Protection.Restrictions.Users { get }
            func get(owner: Swift.String, repo: Swift.String, branch: Swift.String) async throws(GitHub.Failure) -> GitHub.BranchRestrictionPolicy
            func delete(owner: Swift.String, repo: Swift.String, branch: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions: HTTP.Interface {}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 2)
        "protection/restrictions"
    }
}

extension GitHubContracts4.Repos.Branches.Protection.Restrictions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 2)
        "protection/restrictions"
    }
}
