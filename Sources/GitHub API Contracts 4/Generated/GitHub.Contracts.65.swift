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

extension GitHubContracts4.Repos.Branches.Protection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RequiredSignatures: RequiredSignatures.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String, branch: Swift.String) async throws(GitHub.Failure) -> GitHub.ProtectedBranchAdminEnforced
            func create(owner: Swift.String, repo: Swift.String, branch: Swift.String) async throws(GitHub.Failure) -> GitHub.ProtectedBranchAdminEnforced
            func delete(owner: Swift.String, repo: Swift.String, branch: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredSignatures: HTTP.Interface {}

extension GitHubContracts4.Repos.Branches.Protection.RequiredSignatures.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 2)
        "protection/required_signatures"
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredSignatures.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 2)
        "protection/required_signatures"
    }
}

extension GitHubContracts4.Repos.Branches.Protection.RequiredSignatures.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "branches"
        HTTP.Segments.Reserved<Swift.String>(following: 2)
        "protection/required_signatures"
    }
}
